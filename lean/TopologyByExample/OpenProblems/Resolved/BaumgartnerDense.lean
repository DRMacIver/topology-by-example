/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import TopologyByExample.Crosswalk.AssertDecl

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.TinyBundle004

/-!
# Two continuum-dense sets separated by the Cantor set

For the negative consistency direction of Watson's Problem 72 (TBE-OP-0096), we
construct two sets of reals, each meeting every nonempty open set in continuum
many points, as do their complements. There is no continuous injection of the
second into the first, even as subspaces. We first split every uncountable
closed set into two parts of cardinality continuum by repeating every closed
set continuum many times during a Bernstein recursion. Adjoining the Cantor
set to one part preserves both density conditions and changes the subspace
type, since every compact subset of the original part is countable.

This refutes BA(ℝ, ℵ₂) when 𝔠 = ℵ₂ and leaves the positive consistency question open.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

open Set Cardinal Function Topology

namespace TopologyByExample.OpenProblems.Resolved.BaumgartnerDense

open BernsteinRecursion BernsteinUncountableClosed BernsteinMeagreReservoir

private theorem full {S : Set ℝ} (f : ℝ → ℝ) (hi : Injective f) (hs : ∀ x, f x ∈ S) :
    #S = 𝔠 := by
  refine le_antisymm ((mk_set_le _).trans mk_real.le) (mk_real.ge.trans ?_)
  exact mk_le_of_injective (f := fun x => (⟨f x, hs x⟩ : S))
    fun _ _ h => hi (congrArg Subtype.val h)

/-- There is a Bernstein set which splits each uncountable closed set into
two sets of size continuum. -/
public theorem exists_splitter :
    ∃ A : Set ℝ, ∀ C : UClosed, #(A ∩ C.val : Set ℝ) = 𝔠 ∧ #(Aᶜ ∩ C.val : Set ℝ) = 𝔠 := by
  let e : Index ≃ UClosed × ℝ := Classical.choice (Cardinal.eq.mp (by
    rw [cardinal_index, mk_prod, cardinal_family, mk_real, lift_id,
      mul_eq_self aleph0_lt_continuum.le]))
  let F (i : Index) := (e i).1.val
  have hf (i : Index) : #(F i) = 𝔠 := cardinal_member (e i).1
  let a (i : Index) := (BernsteinRecursion.pairs F hf i).1
  let b (i : Index) := (BernsteinRecursion.pairs F hf i).2
  have ha : Injective a := first_injective F hf
  have hb : Injective b := by
    intro i j hij
    rcases lt_trichotomy i j with h | h | h
    · exact (((pairs_spec F hf j).2.2.2 i h).2.2.2 hij.symm).elim
    · exact h
    · exact (((pairs_spec F hf i).2.2.2 j h).2.2.2 hij).elim
  have hd : Disjoint (range a) (range b) := disjoint_ranges F hf
  refine ⟨range a, fun C => ?_⟩
  let j (x : ℝ) := e.symm (C, x)
  have hj : Injective j := fun _ _ h => congrArg Prod.snd (e.symm.injective h)
  have hF (x : ℝ) : F (j x) = C.val := by simp [F, j]
  constructor
  · refine full (a ∘ j) (ha.comp hj) fun x => ⟨mem_range_self _, ?_⟩
    rw [← hF x]
    exact (pairs_spec F hf (j x)).1
  · refine full (b ∘ j) (hb.comp hj) fun x => ⟨?_, ?_⟩
    · exact fun h => disjoint_left.mp hd h (mem_range_self _)
    · rw [← hF x]
      exact (pairs_spec F hf (j x)).2.1

/-- Continuum many points in each nonempty open set. -/
@[expose] public def ContinuumDense (A : Set ℝ) : Prop :=
  ∀ U : Set ℝ, IsOpen U → U.Nonempty → #(A ∩ U : Set ℝ) = 𝔠

private theorem full_of_subset {S T : Set ℝ} (h : #S = 𝔠) (hs : S ⊆ T) : #T = 𝔠 :=
  le_antisymm ((mk_set_le _).trans mk_real.le) (h.ge.trans (mk_le_mk_of_subset hs))

private theorem dense_of_split {A : Set ℝ} (h : ∀ C : UClosed, #(A ∩ C.val : Set ℝ) = 𝔠) :
    ContinuumDense A := by
  intro U ho hne
  obtain ⟨a, b, hab, hsub⟩ := ho.exists_Ioo_subset hne
  obtain ⟨x, hax, hxb⟩ := exists_between hab
  obtain ⟨y, hxy, hyb⟩ := exists_between hxb
  have hu : ¬ (Icc x y).Countable :=
    fun hc => aleph0_lt_continuum.not_ge ((mk_Icc_real hxy).ge.trans hc.le_aleph0)
  exact full_of_subset (h ⟨Icc x y, isClosed_Icc, hu⟩)
    (inter_subset_inter_right _ ((Icc_subset_Ioo hax hyb).trans hsub))

private theorem no_injection {A B : Set ℝ} (h : ∀ C : UClosed, #(Aᶜ ∩ C.val : Set ℝ) = 𝔠)
    (hb : cantorSet ⊆ B) : ¬ ∃ g : B → A, Continuous g ∧ Injective g := by
  rintro ⟨g, hc, hi⟩
  let f : cantorSet → ℝ := Subtype.val ∘ g ∘ Set.inclusion hb
  have hf : Continuous f :=
    continuous_subtypeVal.comp (hc.comp (continuous_inclusion hb))
  have hinj : Injective f := Subtype.val_injective.comp (hi.comp (Set.inclusion_injective hb))
  have : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have hcard : #(range f) = 𝔠 := by
    rw [mk_range_eq _ hinj, mk_congr cantorSetEquivNatToBool,
      ← two_power_aleph0, ← mk_bool, ← mk_nat, ← power_def]
  have hu : ¬ (range f).Countable :=
    fun hct => aleph0_lt_continuum.not_ge (hcard.ge.trans hct.le_aleph0)
  have hn : (Aᶜ ∩ range f).Nonempty := nonempty_coe_sort.mp <| mk_ne_zero_iff.mp <|
    (h ⟨range f, (isCompact_range hf).isClosed, hu⟩).trans_ne
      (aleph0_pos.trans aleph0_lt_continuum).ne'
  obtain ⟨_, ha, x, rfl⟩ := hn
  exact ha (g (Set.inclusion hb x)).property

/-- Even when sets and complements are required to be continuum-dense, one
subspace may fail to admit any continuous injection into the other. -/
public theorem exists_separated_pair :
    ∃ A B : Set ℝ, ContinuumDense A ∧ ContinuumDense Aᶜ ∧ ContinuumDense B ∧
      ContinuumDense Bᶜ ∧ ¬ ∃ g : B → A, Continuous g ∧ Injective g := by
  obtain ⟨A, h⟩ := exists_splitter
  have ha := dense_of_split (A := A) fun C => (h C).1
  have hc := dense_of_split (A := Aᶜ) fun C => (h C).2
  refine ⟨A, A ∪ cantorSet, ha, hc, ?_, ?_,
    no_injection (fun C => (h C).2) subset_union_right⟩
  · intro U ho hne
    exact full_of_subset (ha U ho hne) (inter_subset_inter_left _ subset_union_left)
  · intro U ho hne
    have hd : Dense cantorSetᶜ := (isClosed_isNowhereDense_iff_compl.mp
      ⟨isClosed_cantorSet, nowhereDense_of_closed_totallyDisconnected
        isClosed_cantorSet totallyDisconnected_cantorSet⟩).2
    refine full_of_subset (hc _ (ho.inter isClosed_cantorSet.isOpen_compl)
      (hd.inter_open_nonempty U ho hne)) ?_
    rw [compl_union]
    exact fun _ hx => ⟨⟨hx.1, hx.2.2⟩, hx.2.1⟩

/-- The negative consistency direction of TBE-OP-0096 under 𝔠 = ℵ₂. -/
public theorem not_ba_of_continuum_eq (h : continuum.{0} = aleph 2) :
    ¬ Opit1SetTheoretic.WatsonBaumgartnerBaRealAlephTwo := by
  obtain ⟨A, B, ha, -, hb, -, hn⟩ := exists_separated_pair
  intro he
  obtain ⟨e, heq⟩ := he.2 B A (fun U ho hne => (hb U ho hne).trans h)
    (fun U ho hne => (ha U ho hne).trans h)
  have g : B ≃ₜ A := heq ▸ e.image B
  exact hn ⟨g, g.continuous, g.injective⟩

assert_standard_axioms not_ba_of_continuum_eq

end TopologyByExample.OpenProblems.Resolved.BaumgartnerDense
