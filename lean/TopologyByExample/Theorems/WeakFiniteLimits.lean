/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakBaseLimits
public import TopologyByExample.Theorems.WeakQuotient
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# Weak bases under pointwise finiteness of simultaneous limits

If a convergent set escapes all weak tests at its limit, it can be
thinned to gain an additional limit. Iteration and a diagonal choice
give one infinite set converging to infinitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakLimits

variable {X : Type*} [TopologicalSpace X]

/-- Each infinite set converges to at most finitely many points.
The bound can depend on the set. -/
def FiniteLimits (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, S.Infinite → {x | Alpha.Converges x S}.Finite

omit [TopologicalSpace X] in
private theorem diagonal {D : ℕ → Set X} (hd : Antitone D) (hi : ∀ n, (D n).Infinite) :
    ∃ T : Set X, T.Infinite ∧ ∀ n, (T \ D n).Finite := by
  let P (a : ℕ × X) := a.2 ∈ D a.1
  let R (a b : ℕ × X) := a.1 < b.1 ∧ a.2 ≠ b.2
  have step (s : Finset (ℕ × X)) (_ : ∀ a ∈ s, P a) : ∃ b, P b ∧ ∀ a ∈ s, R a b := by
    let j := s.sup Prod.fst + 1
    obtain ⟨b, hb, hne⟩ := ((hi j).sdiff (s.finite_toSet.image Prod.snd)).nonempty
    exact ⟨(j, b), hb, fun a ha ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) ha),
      fun he ↦ hne ⟨a, ha, he⟩⟩⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P R step
  have hm : StrictMono fun i ↦ (f i).1 := fun _ _ h ↦ (hr _ _ h).1
  have hj : Function.Injective fun i ↦ (f i).2 := by
    intro i j h
    exact le_antisymm (le_of_not_gt fun e ↦ (hr _ _ e).2 h.symm)
      (le_of_not_gt fun e ↦ (hr _ _ e).2 h)
  refine ⟨_, infinite_range_of_injective hj, fun n ↦ ?_⟩
  refine ((finite_Iio n).image (fun i ↦ (f i).2)).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, lt_of_not_ge fun h ↦ hi (hd (h.trans (hm.id_le i)) (hf i)), rfl⟩

/-- Find an infinite subset on which further thinning adds no new limits. -/
theorem FiniteLimits.stable (h : FiniteLimits X) {S : Set X} (hs : S.Infinite) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ V ⊆ T, V.Infinite →
      ∀ y, Alpha.Converges y V → Alpha.Converges y T := by
  by_contra! hn
  let I := {T : Set X // T ⊆ S ∧ T.Infinite}
  have step (T : I) : ∃ V : I, V.val ⊆ T.val ∧
      ∃ y, Alpha.Converges y V.val ∧ ¬Alpha.Converges y T.val := by
    obtain ⟨V, hv, hv', y, hy, hy'⟩ := hn T.val T.property.1 T.property.2
    exact ⟨⟨V, hv.trans T.property.1, hv'⟩, hv, y, hy, hy'⟩
  choose g hg y hy hy' using step
  let t : ℕ → I := Nat.rec ⟨S, Subset.rfl, hs⟩ fun _ s ↦ g s
  have hd : Antitone fun n ↦ (t n).val := antitone_nat_of_succ_le fun n ↦ hg (t n)
  have hn' {i j : ℕ} (hij : i < j) : y (t i) ≠ y (t j) := by
    intro he
    apply hy' (t j)
    rw [← he]
    exact fun U hu ↦ (hy (t i) U hu).subset
      (sdiff_subset_sdiff_left (hd (Nat.succ_le_of_lt hij)))
  have hj : Function.Injective fun i ↦ y (t i) := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun e ↦ hn' e he.symm) (le_of_not_gt fun e ↦ hn' e he)
  obtain ⟨T, ht, ht'⟩ := diagonal hd fun n ↦ (t n).property.2
  apply infinite_range_of_injective hj
  refine (h T ht).subset ?_
  rintro _ ⟨i, rfl⟩ U hu
  refine ((ht' (i + 1)).union (hy (t i) U hu)).subset ?_
  exact fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦
    ⟨by_contra fun hz' ↦ h ⟨hz.1, hz'⟩, hz.2⟩

/-- A uniform bound implies pointwise finiteness. -/
theorem Bounded.finiteLimits (h : Bounded X) : FiniteLimits X := by
  obtain ⟨m, hm⟩ := h
  intro S hs
  by_contra hi
  let e := (show {x | Alpha.Converges x S}.Infinite from hi).natEmbedding _
  exact hm S (fun i ↦ (e i.val).val) hs
    (Subtype.val_injective.comp (e.injective.comp Fin.val_injective)) fun i ↦ (e i.val).property

/-- Finiteness passes back along continuous injections. -/
theorem FiniteLimits.of_injection {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (h : FiniteLimits Y) (hf : Continuous f) (hi : Function.Injective f) :
    FiniteLimits X := by
  intro S hs
  refine ((h (f '' S) (hs.image hi.injOn)).preimage hi.injOn).subset ?_
  intro x hx V hv
  refine ((hx _ (hf.continuousAt.preimage_mem_nhds hv)).image f).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, he⟩
  exact ⟨z, ⟨hz, he⟩, rfl⟩

variable [T1Space X]

/-- One test above the limit meets the converging set at every depth. -/
theorem FiniteLimits.hits (h : FiniteLimits X) {ι : Type*} {q : ι → X}
    {D : ι → ℕ → Set X} (ha : ∀ i, Antitone (D i))
    (ho : ∀ U, IsOpen U ↔ ∀ i, q i ∈ U → ∃ n, D i n ⊆ U)
    {x : X} {S : Set X} (hs : Alpha.Converges x S) (hi : S.Infinite) (hn : x ∉ S) :
    ∃ i, q i = x ∧ ∀ k, (D i k ∩ S).Nonempty := by
  by_contra! he
  obtain ⟨T, ht, ht', hst⟩ := h.stable hi
  have hx : Alpha.Converges x T :=
    fun U hu ↦ (hs U hu).subset (sdiff_subset_sdiff_left ht)
  obtain ⟨y, -, hne, hf, V, hv, hv', hy⟩ := extra_limit ha ho ht' hx
    (fun e ↦ hn (ht e)) (fun i e ↦ (he i e).imp fun _ hh ↦
      (disjoint_iff_inter_eq_empty.mpr hh).mono_right ht)
    ((h T ht').sdiff (t := {x})) (fun e ↦ e.2 rfl) isOpen_univ (mem_univ x)
  exact hf ⟨hst V hv hv' y hy, hne⟩

private theorem FiniteLimits.absorbs (h : FiniteLimits X) {B : X → ℕ → Set X}
    (ha : ∀ x, Antitone (B x)) (hr : ∀ x n, x ∈ B x n)
    (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U) : Absorbs B := by
  intro x S hs k
  by_contra hn
  have ht : Alpha.Converges x (S \ B x k) :=
    fun U hu ↦ (hs U hu).subset (sdiff_subset_sdiff_left sdiff_subset)
  obtain ⟨_, rfl, hh⟩ := h.hits (q := id) ha ho ht hn (fun he ↦ he.2 (hr x k))
  obtain ⟨z, hz, hz'⟩ := hh k
  exact hz'.2 hz

/-- Weak first countability implies α₁ without a uniform multiplicity bound. -/
theorem FiniteLimits.alpha [RadialMore.Weak X] (h : FiniteLimits X) : Alpha.Space .one X := by
  obtain ⟨B, hr, ha, ho⟩ := RadialMore.Weak.out (X := X)
  exact alpha_of_absorbs ha (fun x U hu ↦ (ho U).mp hu x) (h.absorbs ha hr ho)

/-- For Fréchet spaces the same argument yields first countability. -/
theorem FiniteLimits.first [RadialMore.Weak X] [FrechetUrysohnSpace X] (h : FiniteLimits X) :
    FirstCountableTopology X := by
  obtain ⟨B, hr, ha, ho⟩ := RadialMore.Weak.out (X := X)
  exact first_of_absorbs hr (fun x U hu ↦ (ho U).mp hu x) (h.absorbs ha hr ho)

end TopologyByExample.WeakLimits
