import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:remixicon/remixicon.dart';

import '../../../base/define/constant/constant.dart';
import '../../../base/localization/localization.dart';
import 'payment_decline_reason.dart';

@immutable
final class PaymentFailureEntity with Equatable {
  const PaymentFailureEntity({required this.kind, this.authId, this.detail, this.errorCode, this.pendingAuthId, this.isResumable = false});

  final PaymentFailureKind kind;
  final String? authId;
  final String? detail;
  final String? errorCode;
  final String? pendingAuthId;
  final bool isResumable;

  PaymentFailureRoute get route => kind.route;

  PaymentFailureReason get reason => kind.reason;

  String get supportCode => kind.supportCode;

  PaymentFailureEntity toRetriesExhausted() =>
      PaymentFailureEntity(kind: PaymentFailureKind.retriesExhausted, authId: authId, errorCode: errorCode, pendingAuthId: pendingAuthId, isResumable: isResumable);

  PaymentFailureEntity withTrail({required String? declinedAuthId, required String? pendingAuthId}) => PaymentFailureEntity(
    kind: kind,
    authId: authId ?? declinedAuthId,
    detail: detail,
    errorCode: errorCode,
    pendingAuthId: this.pendingAuthId ?? pendingAuthId,
    isResumable: isResumable,
  );

  @override
  List<Object?> get props => [kind, authId, detail, errorCode, pendingAuthId, isResumable];
}

enum PaymentFailureKind {
  cardInactive(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD001'),
  cardBlocked(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD002'),
  cardExpired(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD003'),
  cardOutsideValidityWindow(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD004'),
  channelNotAllowed(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD005'),
  cardLinkInactive(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD006'),
  merchantNotAllowed(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD007'),
  insufficientFunds(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD008'),
  cardLimitExceeded(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD009'),
  servicePaymentInsufficientFunds(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'WAL001'),
  verificationExpired(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD010'),
  verificationFailed(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD011'),
  cardLocked(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD012'),
  velocityLimitExceeded(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD013'),
  tokenInvalidOrExpired(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD014'),
  resendLimitReached(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD015'),
  noRegisteredPhone(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD016'),
  staticCodeUnavailable(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD017'),
  otpDeliveryFailed(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD018'),
  cardNotFound(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD019'),
  rideCardNotFound(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD020'),
  chipUnusable(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD021'),
  chipReadFailed(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD022'),
  qrExpired(PaymentFailureRoute.retryInSdk, PaymentFailureReason.paymentDeclined, 'CRD023'),
  fareChanged(PaymentFailureRoute.retryInPartner, PaymentFailureReason.fareChanged, 'SES001'),
  sessionInvalid(PaymentFailureRoute.retryInPartner, PaymentFailureReason.sdkError, 'SES002'),
  sessionUnavailable(PaymentFailureRoute.retryInPartner, PaymentFailureReason.sdkError, 'SES003'),
  integrationError(PaymentFailureRoute.retryInPartner, PaymentFailureReason.sdkError, 'SES004'),
  corporateBudgetExceeded(PaymentFailureRoute.callHotline, PaymentFailureReason.paymentDeclined, 'POL001'),
  corporatePolicyRejected(PaymentFailureRoute.callHotline, PaymentFailureReason.paymentDeclined, 'POL002'),
  policyCheckUnavailable(PaymentFailureRoute.callHotline, PaymentFailureReason.sdkError, 'POL003'),
  xperiseWalletDeclined(PaymentFailureRoute.callHotline, PaymentFailureReason.paymentDeclined, 'WAL002'),
  xperiseWalletUnavailable(PaymentFailureRoute.callHotline, PaymentFailureReason.sdkError, 'WAL003'),
  corporateWalletRefused(PaymentFailureRoute.callHotline, PaymentFailureReason.paymentDeclined, 'WAL004'),
  systemError(PaymentFailureRoute.callHotline, PaymentFailureReason.sdkError, 'SYS001'),
  unauthorized(PaymentFailureRoute.callHotline, PaymentFailureReason.sdkError, 'SYS002'),
  retriesExhausted(PaymentFailureRoute.callHotline, PaymentFailureReason.paymentDeclined, 'CRD024'),
  rideAlreadyPaid(PaymentFailureRoute.checkRide, PaymentFailureReason.sdkError, 'RID001'),
  rideNotFound(PaymentFailureRoute.checkRide, PaymentFailureReason.sdkError, 'RID002'),
  verificationNotPending(PaymentFailureRoute.checkRide, PaymentFailureReason.sdkError, 'RID003'),
  rideOnCorporateWallet(PaymentFailureRoute.switchMethod, PaymentFailureReason.sdkError, 'MTH001'),
  rideNotOnCorporateWallet(PaymentFailureRoute.switchMethod, PaymentFailureReason.sdkError, 'MTH002');

  const PaymentFailureKind(this.route, this.reason, this.supportCode);

  final PaymentFailureRoute route;
  final PaymentFailureReason reason;
  final String supportCode;

  static PaymentFailureKind fromDecline(PaymentDeclineReason? value) => switch (value) {
    PaymentDeclineReason.insufficientFunds => PaymentFailureKind.insufficientFunds,
    PaymentDeclineReason.cardInactive => PaymentFailureKind.cardInactive,
    PaymentDeclineReason.cardBlocked => PaymentFailureKind.cardBlocked,
    PaymentDeclineReason.cardExpired => PaymentFailureKind.cardExpired,
    PaymentDeclineReason.cardOutsideValidityWindow => PaymentFailureKind.cardOutsideValidityWindow,
    PaymentDeclineReason.cardLinkInactive => PaymentFailureKind.cardLinkInactive,
    PaymentDeclineReason.perTransactionLimitExceeded ||
    PaymentDeclineReason.dailyLimitExceeded ||
    PaymentDeclineReason.monthlyLimitExceeded => PaymentFailureKind.cardLimitExceeded,
    PaymentDeclineReason.corporateMonthlyLimitExceeded => PaymentFailureKind.corporateBudgetExceeded,
    PaymentDeclineReason.tripBudgetExceeded || PaymentDeclineReason.policyViolation || PaymentDeclineReason.employeePolicyViolation => PaymentFailureKind.corporatePolicyRejected,
    PaymentDeclineReason.employeePolicyUnavailable => PaymentFailureKind.policyCheckUnavailable,
    PaymentDeclineReason.merchantNotAllowed || PaymentDeclineReason.mccNotAllowed => PaymentFailureKind.merchantNotAllowed,
    PaymentDeclineReason.channelNotAllowed => PaymentFailureKind.channelNotAllowed,
    PaymentDeclineReason.velocityLimitExceeded => PaymentFailureKind.velocityLimitExceeded,
    PaymentDeclineReason.tokenInvalidOrExpired => PaymentFailureKind.tokenInvalidOrExpired,
    PaymentDeclineReason.verificationCodeRequired || PaymentDeclineReason.verificationCodeInvalid => PaymentFailureKind.verificationFailed,
    PaymentDeclineReason.verificationExpired => PaymentFailureKind.verificationExpired,
    PaymentDeclineReason.cardLockedTooManyAttempts => PaymentFailureKind.cardLocked,
    PaymentDeclineReason.chipCryptogramInvalid || PaymentDeclineReason.chipNonceReplayed || PaymentDeclineReason.chipCounterReplay => PaymentFailureKind.chipReadFailed,
    PaymentDeclineReason.chipCredentialRevoked || PaymentDeclineReason.chipCredentialNotActive => PaymentFailureKind.chipUnusable,
    PaymentDeclineReason.servicePaymentInsufficientFunds => PaymentFailureKind.servicePaymentInsufficientFunds,
    PaymentDeclineReason.servicePaymentAuthFailed ||
    PaymentDeclineReason.servicePaymentInvalidRequest ||
    PaymentDeclineReason.servicePaymentFailed ||
    PaymentDeclineReason.servicePaymentUnavailable ||
    PaymentDeclineReason.servicePaymentInFlight => PaymentFailureKind.xperiseWalletUnavailable,
    PaymentDeclineReason.servicePaymentDeclined ||
    PaymentDeclineReason.servicePaymentUserInvalid ||
    PaymentDeclineReason.servicePaymentDuplicateOrder => PaymentFailureKind.xperiseWalletDeclined,
    PaymentDeclineReason.unknown || null => PaymentFailureKind.corporatePolicyRejected,
  };

  static PaymentFailureKind fromErrorCode(String? value) => switch (value) {
    'ride_already_paid' => PaymentFailureKind.rideAlreadyPaid,
    'ride_not_found' => PaymentFailureKind.rideNotFound,
    'verification_not_pending' => PaymentFailureKind.verificationNotPending,
    'ride_on_corporate_wallet' => PaymentFailureKind.rideOnCorporateWallet,
    'ride_not_on_corporate_wallet' => PaymentFailureKind.rideNotOnCorporateWallet,
    'resend_limit_reached' => PaymentFailureKind.resendLimitReached,
    'otp_expired' => PaymentFailureKind.verificationExpired,
    'no_registered_phone' => PaymentFailureKind.noRegisteredPhone,
    'static_code_unavailable' => PaymentFailureKind.staticCodeUnavailable,
    'otp_delivery_failed' => PaymentFailureKind.otpDeliveryFailed,
    'not_found' => PaymentFailureKind.cardNotFound,
    'ride_card_not_found' => PaymentFailureKind.rideCardNotFound,
    'ride_payment_session_revoked' || XPErrorCodes.sessionAmountChanged => PaymentFailureKind.fareChanged,
    'ride_payment_session_invalid' => PaymentFailureKind.sessionInvalid,
    'ride_payment_session_expired' => PaymentFailureKind.sessionUnavailable,
    'amount_locked' || 'validation_failed' || 'unsupported_entry_mode' || 'idempotency_conflict' || 'forbidden_sub_account_allocation' => PaymentFailureKind.integrationError,
    'corporate_wallet_refused' => PaymentFailureKind.corporateWalletRefused,
    'unauthorized' => PaymentFailureKind.unauthorized,
    _ => PaymentFailureKind.systemError,
  };

  static PaymentFailureKind fromConflictCode(String? value) => switch (value) {
    'amount_locked' => PaymentFailureKind.fareChanged,
    null => PaymentFailureKind.integrationError,
    _ => fromErrorCode(value),
  };

  String getTitle(XPLocaleBase locale) {
    final xpayLocale = locale.payment.xpay;
    return switch (reason) {
      PaymentFailureReason.paymentDeclined || PaymentFailureReason.fareChanged => xpayLocale.paymentDeclinedTitle,
      PaymentFailureReason.sdkError => xpayLocale.paymentNotProcessedTitle,
    };
  }

  String? getBody(XPLocaleBase locale) {
    final outcomeLocale = locale.payment.outcome;
    return switch (this) {
      PaymentFailureKind.cardInactive => outcomeLocale.cardInactiveBody,
      PaymentFailureKind.cardBlocked => outcomeLocale.cardBlockedBody,
      PaymentFailureKind.cardExpired => outcomeLocale.cardExpiredBody,
      PaymentFailureKind.cardOutsideValidityWindow => outcomeLocale.cardOutsideValidityWindowBody,
      PaymentFailureKind.channelNotAllowed => outcomeLocale.channelNotAllowedBody,
      PaymentFailureKind.cardLinkInactive => outcomeLocale.cardLinkInactiveBody,
      PaymentFailureKind.merchantNotAllowed => outcomeLocale.merchantNotAllowedBody,
      PaymentFailureKind.insufficientFunds => outcomeLocale.insufficientFundsBody,
      PaymentFailureKind.cardLimitExceeded => outcomeLocale.cardLimitExceededBody,
      PaymentFailureKind.servicePaymentInsufficientFunds => outcomeLocale.servicePaymentInsufficientFundsBody,
      PaymentFailureKind.verificationExpired => outcomeLocale.verificationExpiredBody,
      PaymentFailureKind.verificationFailed => outcomeLocale.verificationFailedBody,
      PaymentFailureKind.cardLocked => outcomeLocale.cardLockedBody,
      PaymentFailureKind.velocityLimitExceeded => outcomeLocale.velocityLimitExceededBody,
      PaymentFailureKind.tokenInvalidOrExpired => outcomeLocale.tokenInvalidOrExpiredBody,
      PaymentFailureKind.resendLimitReached => outcomeLocale.resendLimitReachedBody,
      PaymentFailureKind.noRegisteredPhone => outcomeLocale.noRegisteredPhoneBody,
      PaymentFailureKind.staticCodeUnavailable => outcomeLocale.staticCodeUnavailableBody,
      PaymentFailureKind.otpDeliveryFailed => outcomeLocale.otpDeliveryFailedBody,
      PaymentFailureKind.cardNotFound => outcomeLocale.cardNotFoundBody,
      PaymentFailureKind.rideCardNotFound => outcomeLocale.rideCardNotFoundBody,
      PaymentFailureKind.chipUnusable => outcomeLocale.chipUnusableBody,
      PaymentFailureKind.chipReadFailed => outcomeLocale.chipReadFailedBody,
      PaymentFailureKind.qrExpired => outcomeLocale.qrExpiredBody,
      PaymentFailureKind.fareChanged => outcomeLocale.fareChangedBody,
      PaymentFailureKind.sessionInvalid => outcomeLocale.sessionInvalidBody,
      PaymentFailureKind.sessionUnavailable => outcomeLocale.sessionUnavailableBody,
      PaymentFailureKind.integrationError => outcomeLocale.integrationErrorBody,
      PaymentFailureKind.corporateBudgetExceeded => outcomeLocale.corporateBudgetExceededBody,
      PaymentFailureKind.corporatePolicyRejected => outcomeLocale.corporatePolicyRejectedBody,
      PaymentFailureKind.policyCheckUnavailable => outcomeLocale.policyCheckUnavailableBody,
      PaymentFailureKind.xperiseWalletDeclined => outcomeLocale.xperiseWalletUnavailableBody,
      PaymentFailureKind.xperiseWalletUnavailable => outcomeLocale.xperiseWalletUnavailableBody,
      PaymentFailureKind.corporateWalletRefused => outcomeLocale.corporateWalletRefusedBody,
      PaymentFailureKind.systemError => outcomeLocale.systemErrorBody,
      PaymentFailureKind.unauthorized => outcomeLocale.unauthorizedBody,
      PaymentFailureKind.retriesExhausted => outcomeLocale.retriesExhaustedBody,
      PaymentFailureKind.rideAlreadyPaid => null,
      PaymentFailureKind.rideNotFound => null,
      PaymentFailureKind.verificationNotPending => null,
      PaymentFailureKind.rideOnCorporateWallet => null,
      PaymentFailureKind.rideNotOnCorporateWallet => null,
    };
  }
}

enum PaymentFailureRoute { switchMethod, retryInSdk, retryInPartner, callHotline, checkRide }

enum PaymentFailureReason {
  paymentDeclined(XPColorSurface.negative, XPColorIcon.negative, Remix.close_circle_line),
  sdkError(XPColorSurface.warning, XPColorIcon.warning, Remix.error_warning_line),
  fareChanged(XPColorSurface.info, XPColorIcon.info, Remix.refresh_line);

  const PaymentFailureReason(this.backgroundColor, this.iconColor, this.icon);

  final Color backgroundColor;
  final Color iconColor;
  final IconData icon;
}
