/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SeqPacket.Ranks

/-!
# Why separating a rank into tokens permits countable approximation

At a fixed bit of a fixed rank, agreement with a single entry of a mask is
enough. No assertion that a whole packet persists in a pointwise limit is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SeqPacket

open PacketScott

open He (Mask Letter width)

variable {ι : Type} {f : Ultrafilter ι} {s : ℚ} {c : Cell}

theorem mask_choice (f : Ultrafilter ι) (p : ι → Mask) (k : ℕ) :
    ∃ t, ∀ᶠ i in (f : Filter ι), p i k = t :=
  Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_, rfl⟩)

/-- Take the ultrafilter limit in the finite alphabet at each coordinate. -/
def limMask (f : Ultrafilter ι) (p : ι → Mask) : Mask :=
  fun k ↦ (mask_choice f p k).choose

theorem limMask_spec (f : Ultrafilter ι) (p : ι → Mask) (k : ℕ) :
    ∀ᶠ i in (f : Filter ι), p i k = limMask f p k := (mask_choice f p k).choose_spec

theorem cutTail_anti (f : Ultrafilter ι) (p : ι → Cut) (r : ℕ → ι) :
    Antitone fun n ↦ (cutTail f p r n).val := by
  intro m n h x hx
  rcases hx with hx | hx
  · exact Or.inl hx
  obtain ⟨k, hk, he⟩ := mem_iUnion₂.mp hx
  exact Or.inr (mem_iUnion₂.mpr ⟨k, h.trans hk, he⟩)

theorem cutTail_diag (f : Ultrafilter ι) (p : ι → Cut) :
    Can f fun r ↦ ∀ x, (∀ m, x ∈ (cutTail f p r m).val) → x ∈ (cutLim f p).val := by
  refine (cutDiag f p).mono fun r hr x h ↦ ?_
  by_contra hn
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hr _ hn)
  obtain ⟨n, hmn, h'⟩ := mem_iUnion₂.mp (Or.resolve_left (h m) hn)
  exact hm n hmn h'


/-- Take coordinatewise limits in the cuts and masks. -/
def limitRule (f : Ultrafilter ι) (p : ι → Rule) : Rule where
  g j := limMask f fun i ↦ (p i).g j
  left := cutLim f (Rule.left ∘ p)
  right := cutLim f (Rule.right ∘ p)

theorem entry (f : Ultrafilter ι) (p : ι → Rule) (j k : ℕ) :
    ∀ᶠ i in (f : Filter ι), (p i).g j k = (limitRule f p).g j k :=
  limMask_spec _ _ _

theorem limit_size (f : Ultrafilter ι) (p : ι → Rule) {t : ℝ}
    (h : ∀ i, Size t c (p i).g) : Size t c (limitRule f p).g := by
  intro j k
  obtain ⟨i, hi⟩ := (entry f p j k).exists
  rw [← hi]
  exact h i j k

theorem limit_accept (f : Ultrafilter ι) (p : ι → Rule) :
    accept (limitRule f p) = limSet f (accept ∘ p) := by
  ext x
  obtain ⟨a, j, k⟩ := x
  constructor
  · rintro ⟨hl, hr, hg⟩
    have hl' : ∀ᶠ i in (f : Filter ι), name a ∈ (p i).left.val := hl
    have hr' : ∀ᶠ i in (f : Filter ι), -name a ∈ (p i).right.val := hr
    change ∀ᶠ i in (f : Filter ι), (a, j, k) ∈ accept (p i)
    filter_upwards [hl', hr', entry f p j k] with i hi hi' he
    exact ⟨hi, hi', show mark a j k ⊆ (p i).g j k by rw [he]; exact hg⟩
  intro hx
  have h : ∀ᶠ i in (f : Filter ι), (a, j, k) ∈ accept (p i) := hx
  refine ⟨h.mono fun _ he ↦ he.1, h.mono fun _ he ↦ he.2.1, ?_⟩
  obtain ⟨i, hi, he⟩ := (h.and (entry f p j k)).exists
  change mark a j k ⊆ (limitRule f p).g j k
  rw [← he]
  exact hi.2.2

theorem narrow_lim (f : Ultrafilter ι) (u : ι → Set (Entry Level))
    (h : ∀ i, Admissible (He.p s) c (u i)) : Admissible (He.p s) c (limSet f u) := by
  choose p hp he using h
  exact ⟨_, limit_size f p hp, (limit_accept f p).trans (congrArg (limSet f) (funext he))⟩

/-- Enlarge the limit to cover a chosen tail. -/
def coverRule (s : ℚ) (c : Cell) (f : Ultrafilter ι) (p : ι → Rule)
    (r : ℕ → ι) (m : ℕ) : Rule where
  g j k := (limitRule f p).g j k ∪
    (Finset.Ico m (cost s (index c j k))).biUnion fun n ↦ (p (r n)).g j k
  left := cutTail f (Rule.left ∘ p) r m
  right := cutTail f (Rule.right ∘ p) r m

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

theorem cover_anti (s : ℚ) (c : Cell) (f : Ultrafilter ι) (p : ι → Rule) (r : ℕ → ι) :
    Antitone (fun m ↦ accept (coverRule s c f p r m)) := by
  intro m n h x hx
  obtain ⟨h1, h2, h3⟩ := hx
  refine ⟨cutTail_anti f (Rule.left ∘ p) r h h1,
    cutTail_anti f (Rule.right ∘ p) r h h2, h3.trans ?_⟩
  apply Finset.union_subset_union (Finset.Subset.refl _)
  intro a ha
  obtain ⟨k, hk, hk'⟩ := Finset.mem_biUnion.mp ha
  obtain ⟨hk1, hk2⟩ := Finset.mem_Ico.mp hk
  exact Finset.mem_biUnion.mpr ⟨k, Finset.mem_Ico.mpr ⟨h.trans hk1, hk2⟩, hk'⟩

theorem cover_diag (s : ℚ) (c : Cell) (f : Ultrafilter ι) (p : ι → Rule) :
    Can f fun r ↦ ∀ x, (∀ n, x ∈ accept (coverRule s c f p r n)) ↔
      x ∈ limSet f (accept ∘ p) := by
  refine ((cutTail_diag f (Rule.left ∘ p)).and (cutTail_diag f (Rule.right ∘ p))).mono ?_
  rintro r ⟨hl, hr⟩ ⟨a, j, k⟩
  rw [← limit_accept]
  constructor
  · intro h
    refine ⟨hl _ fun n ↦ (h n).1, hr _ fun n ↦ (h n).2.1, ?_⟩
    have he := (h (cost s (index c j k))).2.2
    change mark a j k ⊆ (limitRule f p).g j k
    simpa [coverRule] using he
  rintro ⟨h1, h2, h3⟩ n
  exact ⟨Or.inl h1, Or.inl h2, h3.trans Finset.subset_union_left⟩

theorem cover_contains (f : Ultrafilter ι) (p : ι → Rule) (r : ℕ → ι)
    (n : ℕ) (h : ∀ j k, cost s (index c j k) ≤ n →
      (p (r n)).g j k = (limitRule f p).g j k) :
    accept (p (r n)) ⊆ accept (coverRule s c f p r n) := by
  rintro ⟨a, j, k⟩ ⟨h1, h2, h3⟩
  refine ⟨Or.inr (mem_iUnion₂.mpr ⟨n, le_refl _, h1⟩),
    Or.inr (mem_iUnion₂.mpr ⟨n, le_refl _, h2⟩), h3.trans ?_⟩
  change (p (r n)).g j k ⊆ (coverRule s c f p r n).g j k
  rcases le_or_gt (cost s (index c j k)) n with he | he
  · rw [h _ _ he]
    exact Finset.subset_union_left
  exact fun _ hx ↦ Finset.mem_union_right _ (Finset.mem_biUnion.mpr
    ⟨n, Finset.mem_Ico.mpr ⟨le_rfl, he⟩, hx⟩)

end TopologyByExample.SeqPacket
