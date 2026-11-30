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

  bool get showsBody => kind.showsBody;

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
  cardInactive(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD001', showsBody: true),
  cardBlocked(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD002', showsBody: true),
  cardExpired(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD003', showsBody: true),
  cardOutsideValidityWindow(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD004', showsBody: true),
  channelNotAllowed(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD005', showsBody: true),
  cardLinkInactive(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD006', showsBody: true),
  merchantNotAllowed(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD007', showsBody: true),
  insufficientFunds(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD008', showsBody: true),
  cardLimitExceeded(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD009', showsBody: true),
  servicePaymentInsufficientFunds(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'WAL001', showsBody: false),
  verificationExpired(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD010', showsBody: true),
  verificationFailed(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD011', showsBody: true),
  cardLocked(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD012', showsBody: true),
  velocityLimitExceeded(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD013', showsBody: true),
  tokenInvalidOrExpired(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD014', showsBody: true),
  resendLimitReached(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD015', showsBody: true),
  noRegisteredPhone(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD016', showsBody: true),
  staticCodeUnavailable(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD017', showsBody: true),
  otpDeliveryFailed(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD018', showsBody: true),
  cardNotFound(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD019', showsBody: true),
  rideCardNotFound(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD020', showsBody: true),
  chipUnusable(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD021', showsBody: true),
  chipReadFailed(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD022', showsBody: true),
  qrExpired(route: PaymentFailureRoute.retryInSdk, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD023', showsBody: true),
  fareChanged(route: PaymentFailureRoute.retryInPartner, reason: PaymentFailureReason.fareChanged, supportCode: 'SES001', showsBody: false),
  sessionInvalid(route: PaymentFailureRoute.retryInPartner, reason: PaymentFailureReason.sdkError, supportCode: 'SES002', showsBody: false),
  sessionUnavailable(route: PaymentFailureRoute.retryInPartner, reason: PaymentFailureReason.sdkError, supportCode: 'SES003', showsBody: false),
  integrationError(route: PaymentFailureRoute.retryInPartner, reason: PaymentFailureReason.sdkError, supportCode: 'SES004', showsBody: false),
  corporateBudgetExceeded(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.paymentDeclined, supportCode: 'POL001', showsBody: true),
  corporatePolicyRejected(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.paymentDeclined, supportCode: 'POL002', showsBody: true),
  policyCheckUnavailable(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.sdkError, supportCode: 'POL003', showsBody: true),
  xperiseWalletDeclined(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.paymentDeclined, supportCode: 'WAL002', showsBody: false),
  xperiseWalletUnavailable(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.sdkError, supportCode: 'WAL003', showsBody: false),
  corporateWalletRefused(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.paymentDeclined, supportCode: 'WAL004', showsBody: false),
  systemError(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.sdkError, supportCode: 'SYS001', showsBody: false),
  unauthorized(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.sdkError, supportCode: 'SYS002', showsBody: false),
  retriesExhausted(route: PaymentFailureRoute.callHotline, reason: PaymentFailureReason.paymentDeclined, supportCode: 'CRD024', showsBody: true),
  rideAlreadyPaid(route: PaymentFailureRoute.checkRide, reason: PaymentFailureReason.sdkError, supportCode: 'RID001', showsBody: false),
  rideNotFound(route: PaymentFailureRoute.checkRide, reason: PaymentFailureReason.sdkError, supportCode: 'RID002', showsBody: false),
  verificationNotPending(route: PaymentFailureRoute.checkRide, reason: PaymentFailureReason.sdkError, supportCode: 'RID003', showsBody: false),
  rideOnCorporateWallet(route: PaymentFailureRoute.switchMethod, reason: PaymentFailureReason.sdkError, supportCode: 'MTH001', showsBody: false),
  rideNotOnCorporateWallet(route: PaymentFailureRoute.switchMethod, reason: PaymentFailureReason.sdkError, supportCode: 'MTH002', showsBody: false);

  const PaymentFailureKind({required this.route, required this.reason, required this.supportCode, required this.showsBody});

  final PaymentFailureRoute route;
  final PaymentFailureReason reason;
  final String supportCode;
  final bool showsBody;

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
