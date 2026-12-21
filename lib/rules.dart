// R1: 12-18 credit hours. R2: below 12 only if final semester with advisor approval.
// Assumption: an approved final-semester student needs more than 0 hours.
bool isAllowed(int hours, bool finalSemester, bool approval) {
  if (hours > 18) return false;
  if (hours >= 12) return true;
  return hours > 0 && finalSemester && approval;
}
