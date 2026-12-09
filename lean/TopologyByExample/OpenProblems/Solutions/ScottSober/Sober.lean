/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScottSober.Isolation
public import Mathlib.Data.Nat.Pairing

/-!
# Countable meet-continuous lattices are Scott sober

Xu and Ji (*Every countable meet-continuous lattice is Scott sober*, arXiv:2609.19612, preprint,
Theorem 1.1) prove that the Scott space of a countable meet-continuous complete lattice is
sober. Their proof has three parts: a countable family of directed sets detecting Scott
openness (their Proposition 3.3, here `scottOpen_of_tests` in `Isolation.lean`); a selection
argument by successive finite choices showing that the Scott topology of a product of two such
lattices is the product topology (their Proposition 4.1); and the standard argument that joint
continuity of binary join makes every irreducible closed set directed.

We combine the last two parts: the selection argument is run only for the Scott-open set
`{(u, v) | u ⊔ v ∉ C}` determined by a Scott-closed set `C`, and directly produces Scott-open
sets `U ∋ x`, `V ∋ y` with `u ⊔ v ∉ C` for `u ∈ U`, `v ∈ V` (`sup_mem_of_tests`). The tests are
indexed by `ℕ` and visited through the pairing function, one left and one right test per stage,
and a member of a test is added whenever one is compatible with all points chosen so far,
rather than only when the test is triggered. This rearrangement of the argument is ours. The
product-topology identity itself is not formalized.

## Main result

* `isSoberSpace_of_countable`: a countable meet-continuous complete lattice is sober in its
  Scott topology.

The arXiv version (v1) of Xu–Ji, an unrefereed preprint, was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp0221
  TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.ScottSober

variable {K : Type} [CompleteLattice K]

/-- If, for each `g` in a finite set `G`, some member of a nonempty directed set `D` has a
property that persists upwards, then a single member of `D` has it for all `g ∈ G`. -/
theorem exists_mem_forall_finset {D : Set K} (hD : D.Nonempty) (hdir : DirectedOn (· ≤ ·) D)
    {P : K → K → Prop} (hP : ∀ g e e', e ≤ e' → P g e → P g e') (G : Finset K)
    (hG : ∀ g ∈ G, ∃ e ∈ D, P g e) : ∃ e ∈ D, ∀ g ∈ G, P g e := by
  classical
  induction G using Finset.induction_on with
  | empty => obtain ⟨e, he⟩ := hD; exact ⟨e, he, by simp⟩
  | insert a G _ ih =>
    obtain ⟨e₁, he₁, h₁⟩ := ih fun g hg ↦ hG g (Finset.mem_insert_of_mem hg)
    obtain ⟨e₂, he₂, h₂⟩ := hG a (Finset.mem_insert_self a G)
    obtain ⟨e, he, h₁e, h₂e⟩ := hdir e₁ he₁ e₂ he₂
    refine ⟨e, he, fun g hg ↦ ?_⟩
    rcases Finset.mem_insert.1 hg with rfl | hg
    · exact hP _ _ _ h₂e h₂
    · exact hP _ _ _ h₁e (h₁ g hg)

/-- A Scott-closed set containing `sSup D ⊔ g` misses some `e ⊔ g`, `e ∈ D`, unless it
contains `sSup D ⊔ g`. -/
theorem exists_sup_notMem {C : Set K} (hC : ScottClosed C) {D : Set K} (hD : D.Nonempty)
    (hdir : DirectedOn (· ≤ ·) D) {g : K} (hg : sSup D ⊔ g ∉ C) : ∃ e ∈ D, e ⊔ g ∉ C := by
  by_contra! h
  apply hg
  refine hC.2 (d := (· ⊔ g) '' D) (by rintro _ ⟨e, he, rfl⟩; exact h e he) (hD.image _) ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hdir x hx y hy
    exact ⟨z ⊔ g, ⟨z, hz, rfl⟩, sup_le_sup_right hxz g, sup_le_sup_right hyz g⟩
  · refine ⟨?_, fun u hu ↦ ?_⟩
    · rintro _ ⟨e, he, rfl⟩
      exact sup_le_sup_right (le_sSup he) g
    · obtain ⟨e₀, he₀⟩ := hD
      exact sup_le (sSup_le fun e he ↦ le_sup_left.trans (hu ⟨e, he, rfl⟩))
        (le_sup_right.trans (hu ⟨e₀, he₀, rfl⟩))

/-- The complement of a Scott-open set is Scott-closed. -/
theorem ScottOpen.scottClosed_compl {U : Set K} (hU : ScottOpen U) : ScottClosed Uᶜ := by
  refine ⟨hU.1.compl, fun d hd hne hdir a ha haU ↦ ?_⟩
  obtain ⟨z, hzd, hzU⟩ := hU.2 d hne hdir (ha.sSup_eq ▸ haU)
  exact hd hzd hzU

/-- **Selection argument** (after Xu–Ji, Proposition 4.1, specialised to binary join). Let `T` be
a countable family of nonempty directed sets detecting Scott openness. A Scott-closed irreducible
set is closed under binary joins. -/
theorem sup_mem_of_tests (T : ℕ → Set K) (hT : ∀ n, (T n).Nonempty ∧ DirectedOn (· ≤ ·) (T n))
    (hcompl : ∀ U : Set K, IsUpperSet U → (∀ n, sSup (T n) ∈ U → (T n ∩ U).Nonempty) →
      ScottOpen U)
    {C : Set K} (hC : ScottClosed C) (hirr : OrdIrred C) {x y : K} (hx : x ∈ C) (hy : y ∈ C) :
    x ⊔ y ∈ C := by
  classical
  by_contra hxy
  -- `P g e`: `e ⊔ g ∉ C`, which persists upwards in `e`
  have hP : ∀ g e e' : K, e ≤ e' → e ⊔ g ∉ C → e' ⊔ g ∉ C := fun g e e' h he he' ↦
    he (hC.1 (sup_le_sup_right h g) he')
  let Good : Finset K → Finset K → Prop := fun F G ↦ ∀ f ∈ F, ∀ g ∈ G, f ⊔ g ∉ C
  let stepL : Set K → Finset K → Finset K → Finset K := fun D F G ↦
    if h : ∃ e ∈ D, ∀ g ∈ G, e ⊔ g ∉ C then insert (Classical.choose h) F else F
  let stepR : Set K → Finset K → Finset K → Finset K := fun D F G ↦
    if h : ∃ e ∈ D, ∀ f ∈ F, e ⊔ f ∉ C then insert (Classical.choose h) G else G
  have hL : ∀ D F G, Good F G → Good (stepL D F G) G := by
    intro D F G hg f hf g hgG
    simp only [stepL] at hf
    split_ifs at hf with h
    · rcases Finset.mem_insert.1 hf with rfl | hf
      · exact (Classical.choose_spec h).2 g hgG
      · exact hg f hf g hgG
    · exact hg f hf g hgG
  have hR : ∀ D F G, Good F G → Good F (stepR D F G) := by
    intro D F G hg f hf g hgG
    simp only [stepR] at hgG
    split_ifs at hgG with h
    · rcases Finset.mem_insert.1 hgG with rfl | hgG
      · rw [sup_comm]; exact (Classical.choose_spec h).2 f hf
      · exact hg f hf g hgG
    · exact hg f hf g hgG
  let step : ℕ → Finset K × Finset K → Finset K × Finset K := fun n s ↦
    (stepL (T n.unpair.1) s.1 s.2, stepR (T n.unpair.1) (stepL (T n.unpair.1) s.1 s.2) s.2)
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → Finset K × Finset K, st 0 = ({x}, {y}) ∧
      ∀ n, st (n + 1) = step n (st n) :=
    ⟨fun n ↦ Nat.rec ({x}, {y}) (fun n s ↦ step n s) n, rfl, fun _ ↦ rfl⟩
  have hgood : ∀ n, Good (st n).1 (st n).2 := by
    intro n
    induction n with
    | zero =>
      rw [hst0]
      intro f hf g hg
      rw [Finset.mem_singleton.1 hf, Finset.mem_singleton.1 hg]
      exact hxy
    | succ n ih => rw [hst]; exact hR _ _ _ (hL _ _ _ ih)
  have hsubL : ∀ D F G, F ⊆ stepL D F G := fun D F G ↦ by
    simp only [stepL]; split_ifs
    · exact Finset.subset_insert _ _
    · exact subset_rfl
  have hsubR : ∀ D F G, G ⊆ stepR D F G := fun D F G ↦ by
    simp only [stepR]; split_ifs
    · exact Finset.subset_insert _ _
    · exact subset_rfl
  have hmono1 : Monotone fun n ↦ (st n).1 := monotone_nat_of_le_succ fun n ↦ by
    simp only [hst]; exact hsubL _ _ _
  have hmono2 : Monotone fun n ↦ (st n).2 := monotone_nat_of_le_succ fun n ↦ by
    simp only [hst]; exact hsubR _ _ _
  let U : Set K := {u | ∃ n, ∃ f ∈ (st n).1, f ≤ u}
  let V : Set K := {v | ∃ n, ∃ g ∈ (st n).2, g ≤ v}
  have hUV : ∀ u ∈ U, ∀ v ∈ V, u ⊔ v ∉ C := by
    rintro u ⟨n, f, hf, hfu⟩ v ⟨m, g, hg, hgv⟩ huv
    exact hgood (max n m) f (hmono1 (le_max_left n m) hf) g (hmono2 (le_max_right n m) hg)
      (hC.1 (sup_le_sup hfu hgv) huv)
  have hupU : IsUpperSet U := fun a b hab ⟨n, f, hf, hfa⟩ ↦ ⟨n, f, hf, hfa.trans hab⟩
  have hupV : IsUpperSet V := fun a b hab ⟨n, g, hg, hga⟩ ↦ ⟨n, g, hg, hga.trans hab⟩
  have hUo : ScottOpen U := hcompl U hupU fun n ⟨k, f, hf, hfs⟩ ↦ by
    set N := Nat.pair n k
    have hkN : k ≤ N := Nat.right_le_pair n k
    have hN : N.unpair.1 = n := by simp [N]
    have hex : ∃ e ∈ T n, ∀ g ∈ (st N).2, e ⊔ g ∉ C := by
      refine exists_mem_forall_finset (hT n).1 (hT n).2 hP _ fun g hg ↦ ?_
      refine exists_sup_notMem hC (hT n).1 (hT n).2 fun h ↦ ?_
      exact hgood N f (hmono1 hkN hf) g hg (hC.1 (sup_le_sup_right hfs g) h)
    have hmem : (st (N + 1)).1 = stepL (T n) (st N).1 (st N).2 := by
      rw [hst]; simp only [step, hN]
    have hins : stepL (T n) (st N).1 (st N).2 = insert (Classical.choose hex) (st N).1 :=
      dite_eq_left_of_eq_true (eq_true hex)
    exact ⟨Classical.choose hex, (Classical.choose_spec hex).1, N + 1, _,
      hmem ▸ hins ▸ Finset.mem_insert_self _ _, le_rfl⟩
  have hVo : ScottOpen V := hcompl V hupV fun n ⟨k, g, hg, hgs⟩ ↦ by
    set N := Nat.pair n k
    have hkN : k ≤ N := Nat.right_le_pair n k
    have hN : N.unpair.1 = n := by simp [N]
    set F' := stepL (T n) (st N).1 (st N).2
    have hgood' : Good F' (st N).2 := hL _ _ _ (hgood N)
    have hex : ∃ e ∈ T n, ∀ f ∈ F', e ⊔ f ∉ C := by
      refine exists_mem_forall_finset (hT n).1 (hT n).2 hP _ fun f hf ↦ ?_
      refine exists_sup_notMem hC (hT n).1 (hT n).2 fun h ↦ ?_
      exact hgood' f hf g (hmono2 hkN hg) (hC.1 (sup_comm f g ▸ sup_le_sup_right hgs f) h)
    have hmem : (st (N + 1)).2 = stepR (T n) F' (st N).2 := by
      rw [hst]; simp only [step, hN, F']
    have hins : stepR (T n) F' (st N).2 = insert (Classical.choose hex) (st N).2 :=
      dite_eq_left_of_eq_true (eq_true hex)
    exact ⟨Classical.choose hex, (Classical.choose_spec hex).1, N + 1, _,
      hmem ▸ hins ▸ Finset.mem_insert_self _ _, le_rfl⟩
  have hcov : C ⊆ Uᶜ ∪ Vᶜ := by
    intro z hz
    by_contra h
    simp only [mem_union, mem_compl_iff, not_or, not_not] at h
    exact hUV z h.1 z h.2 (by rwa [sup_idem])
  rcases hirr.2 _ _ hUo.scottClosed_compl hVo.scottClosed_compl hcov with h | h
  · exact h hx ⟨0, x, by rw [hst0]; exact Finset.mem_singleton_self x, le_rfl⟩
  · exact h hy ⟨0, y, by rw [hst0]; exact Finset.mem_singleton_self y, le_rfl⟩

/-- **Xu–Ji, Theorem 1.1 (sobriety).** A countable meet-continuous complete lattice is sober in
its Scott topology. -/
theorem isSoberSpace_of_countable [Countable K] (hK : MeetContinuous K) :
    @IsSoberSpace K (scottTop K) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (K × K)
  let T : ℕ → Set K := fun n ↦ if IsTest (e n).1 (e n).2 then testSet (e n).1 (e n).2 else {⊥}
  have hT : ∀ n, (T n).Nonempty ∧ DirectedOn (· ≤ ·) (T n) := fun n ↦ by
    simp only [T]
    split_ifs with h
    · exact ⟨h.nonempty, h.directedOn⟩
    · exact ⟨singleton_nonempty _, fun a ha b hb ↦
        ⟨⊥, rfl, (mem_singleton_iff.1 ha).le, (mem_singleton_iff.1 hb).le⟩⟩
  have hcompl : ∀ U : Set K, IsUpperSet U → (∀ n, sSup (T n) ∈ U → (T n ∩ U).Nonempty) →
      ScottOpen U := fun U hU h ↦ scottOpen_of_tests hK hU fun t d htest htd ↦ by
    obtain ⟨n, hn⟩ := he (t, d)
    have hTn : T n = testSet t d := by simp only [T, hn, htest, ↓reduceIte]
    exact hTn ▸ h n (hTn ▸ htest.sSup_eq ▸ htd)
  refine isSoberSpace_of_forall fun C hC hirr ↦ ⟨sSup C, ?_⟩
  have hdir : DirectedOn (· ≤ ·) C := fun a ha b hb ↦
    ⟨a ⊔ b, sup_mem_of_tests T hT hcompl hC hirr ha hb, le_sup_left, le_sup_right⟩
  have hmem : sSup C ∈ C := hC.2 subset_rfl hirr.1 hdir (isLUB_sSup C)
  exact Subset.antisymm (fun z hz ↦ le_sSup hz) fun z hz ↦ hC.1 hz hmem

end TopologyByExample.OpenProblems.Solutions.ScottSober
