/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch23

/-!
# Halbeisen 23.3: Ramsey ultrafilters are Halpern–Läuchli ultrafilters

The item says that every Ramsey ultrafilter is a Halpern–Läuchli ultrafilter. Both notions are glossary
definitions of this chapter: `IsRamseyUltrafilter` (Chapter 11) and `IsHLUltrafilter` (Chapter 23, the
ultrafilters on `[ω]^ω` that, for every perfect tree and every two-colouring of its finite sequences, admit a
perfect subtree and a set in the ultrafilter on whose levels the colouring is constant). The statement is
rendered on `Ultrafilter ℕ`, as the glossary does. The item's proof, which uses the fact that Ramsey
ultrafilters are Q-points, is not formalized here; this file states the claim only.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Halbeisen 23.3. Every Ramsey ultrafilter is a Halpern–Läuchli ultrafilter. -/
theorem IsRamseyUltrafilter.isHLUltrafilter {U : Ultrafilter ℕ} (hU : IsRamseyUltrafilter U) :
    IsHLUltrafilter U := by
  sorry

end Halbeisen
