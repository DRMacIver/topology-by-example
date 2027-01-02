/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.Ranks

/-!
# Taking limits of masks and covering tails

The limiting mask together with finitely many exceptions at each
coordinate suffices to cover a suitably thinned sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.PacketScott

open He (Mask Letter width)

variable {ι : Type} {f : Ultrafilter ι} {s : ℚ} {c : Cell}

theorem mask_choice (f : Ultrafilter ι) (p : ι → Mask) (k : ℕ) :
    ∃ t, ∀ᶠ i in (f : Filter ι), p i k = t :=
  Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_, rfl⟩)

/-- Coordinatewise limit, using the finite alphabets. -/
def limMask (f : Ultrafilter ι) (p : ι → Mask) : Mask :=
  fun k ↦ (mask_choice f p k).choose

theorem limMask_spec (f : Ultrafilter ι) (p : ι → Mask) (k : ℕ) :
    ∀ᶠ i in (f : Filter ι), p i k = limMask f p k := (mask_choice f p k).choose_spec

/-- Take the limit separately on every test. -/
def limitRule (f : Ultrafilter ι) (p : ι → Rule) : Rule where
  g j := limMask f fun i ↦ (p i).g j

theorem entry (f : Ultrafilter ι) (p : ι → Rule) (j k : ℕ) :
    ∀ᶠ i in (f : Filter ι), (p i).g j k = (limitRule f p).g j k :=
  limMask_spec _ _ _

theorem limit_size (f : Ultrafilter ι) (p : ι → Rule) {t : ℝ}
    (h : ∀ i, Size t c (p i).g) : Size t c (limitRule f p).g := by
  intro j k
  obtain ⟨i, hi⟩ := (entry f p j k).exists
  rw [← hi]
  exact h i j k

/-- Enlarge the limiting mask to include the exceptional earlier terms. -/
def coverRule (s : ℚ) (c : Cell) (f : Ultrafilter ι) (p : ι → Rule)
    (r : ℕ → ι) (m : ℕ) : Rule where
  g j k := (limitRule f p).g j k ∪
    (Finset.Ico m (cost s (index c j k))).biUnion fun n ↦ (p (r n)).g j k

theorem cover_size (f : Ultrafilter ι) (p : ι → Rule)
    (h : ∀ i, Size (He.p s) c (p i).g) (r : ℕ → ι) (m : ℕ) :
    Size (He.u s) c (coverRule s c f p r m).g := by
  intro j k
  let N := cost s (index c j k)
  let M := width (He.p s) (He.weight (index c j k))
  let F := (Finset.Ico m N).biUnion (fun n ↦ (p (r n)).g j k)
  have hf : F.card ≤ N * M :=
    Finset.card_biUnion_le.trans (calc
      _ ≤ ∑ _n ∈ Finset.Ico m N, M := Finset.sum_le_sum fun n _ ↦ h (r n) j k
      _ = (N - m) * M := by simp
      _ ≤ _ := Nat.mul_le_mul_right _ (Nat.sub_le _ _))
  calc
    _ ≤ ((limitRule f p).g j k).card + F.card := Finset.card_union_le _ _
    _ ≤ M + N * M := Nat.add_le_add (limit_size f p h j k) hf
    _ = (N + 1) * M := by rw [Nat.add_mul, one_mul, Nat.add_comm]
    _ ≤ _ := enough s _

end TopologyByExample.PacketScott
