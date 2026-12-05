/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.7: the reaping number is at most the ultrafilter number

The item states that the reaping number `𝔯` is at most the ultrafilter number `𝔲`. Both cardinal
characteristics are the least cardinalities of families with their property, as given by the chapter
glossary (`reapingNumber` and `ultrafilterNumber`), so the claim is that a base for a non-principal
ultrafilter of least cardinality is a reaping family, which yields the inequality. The book's proof of
the item is not formalized here beyond its statement; the statement is a single theorem.

No degenerate-case hypothesis is added, and no claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 9.7. The reaping number is at most the ultrafilter number. -/
theorem reapingNumber_le_ultrafilterNumber : reapingNumber ≤ ultrafilterNumber := by
  sorry

end Halbeisen
