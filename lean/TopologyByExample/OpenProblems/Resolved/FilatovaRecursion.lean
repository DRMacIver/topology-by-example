/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Resolvable
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.DerivedSet
import Mathlib.Tactic

/-!
# Two dense sets from large discrete sets

Let `κ` be a regular cardinal. A subset `D` of `S` is *spread out* in `S` if it has at least `κ`
points, every subset with at least `κ` points has an accumulation point in `S`, no smaller subset
has one, and `D` is disjoint from the set of its accumulation points in `S`. If `S` has at most `κ`
points and densely many of them are accumulation points of spread out sets, then `S` has two
disjoint dense subsets.

The two sets are built by a recursion of length `κ`. At each step a spread out set is added to one
of them and the set of its accumulation points to the other one.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46, Lemma 2.4.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal Filter Topology

universe u v

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

/-- Recursion along a well-order, where the condition on each value depends on the earlier ones. -/
theorem exists_recursion {ι : Type u} {β : Type v} [Nonempty β] [LinearOrder ι] [WellFoundedLT ι]
    (S : ι → (ι → β) → β → Prop)
    (hcongr : ∀ a G G', (∀ b < a, G b = G' b) → ∀ p, S a G p → S a G' p)
    (hstep : ∀ a G, (∀ b < a, S b G (G b)) → ∃ p, S a G p) : ∃ F : ι → β, ∀ a, S a F (F a) := by
  classical
  let ext : ∀ a : ι, (∀ b, b < a → β) → ι → β := fun a G b ↦
    if h : b < a then G b h else Classical.arbitrary β
  let F : ι → β := (wellFounded_lt (α := ι)).fix fun a G ↦ Classical.epsilon fun p ↦ S a (ext a G) p
  have hF : ∀ a, F a = Classical.epsilon fun p ↦ S a (ext a fun b _ ↦ F b) p := fun a ↦
    (wellFounded_lt (α := ι)).fix_eq _ a
  have hext : ∀ a, ∀ b < a, ext a (fun b _ ↦ F b) b = F b := fun a b hb ↦ dite_eq_left hb
  refine ⟨F, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    obtain ⟨p, hp⟩ := hstep a F ih
    refine hcongr a _ F (hext a) _ ?_
    rw [hF a]
    exact Classical.epsilon_spec (p := fun p ↦ S a (ext a fun b _ ↦ F b) p)
      ⟨p, hcongr a F _ (fun b hb ↦ (hext a b hb).symm) p hp⟩

variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}} {S : Set X}

/-- The accumulation points of `D` in `S`. -/
def acc (S D : Set X) : Set X := {x ∈ S | AccPt x (𝓟 D)}

theorem acc_subset (S D : Set X) : acc S D ⊆ S := fun _ h ↦ h.1

theorem acc_subset_closure (S D : Set X) : acc S D ⊆ closure D := fun _ h ↦
  mem_closure_iff_clusterPt.mpr h.2.clusterPt

theorem acc_mono (S : Set X) {D E : Set X} (h : D ⊆ E) : acc S D ⊆ acc S E := fun _ hx ↦
  ⟨hx.1, hx.2.mono (principal_mono.mpr h)⟩

theorem acc_union (S D E : Set X) : acc S (D ∪ E) = acc S D ∪ acc S E := by
  ext x
  simp only [acc, mem_ofPred_eq, mem_union, ← sup_principal, accPt_sup]
  tauto

/-- Accumulation points of a set are accumulation points of its part in a neighbourhood. -/
theorem acc_inter_open {D U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ acc S D) (hxU : x ∈ U) :
    x ∈ acc S (U ∩ D) := by
  refine ⟨hx.1, ?_⟩
  rw [accPt_iff_nhds]
  intro V hV
  obtain ⟨y, hy, hne⟩ := (accPt_iff_nhds.mp hx.2) (V ∩ U) (inter_mem hV (hU.mem_nhds hxU))
  exact ⟨y, ⟨hy.1.1, hy.1.2, hy.2⟩, hne⟩

/-- A set `D` is spread out in `S` at the cardinal `κ`. -/
structure SpreadOut (κ : Cardinal.{u}) (S D : Set X) : Prop where
  subset : D ⊆ S
  le : κ ≤ #D
  disjoint : Disjoint D (acc S D)
  small : ∀ E ⊆ D, #E < κ → acc S E = ∅
  large : ∀ E ⊆ D, κ ≤ #E → (acc S E).Nonempty

theorem SpreadOut.mono {D E : Set X} (h : SpreadOut κ S D) (hE : E ⊆ D) (hk : κ ≤ #E) :
    SpreadOut κ S E where
  subset := hE.trans h.subset
  le := hk
  disjoint := h.disjoint.mono hE (acc_mono S hE)
  small F hF := h.small F (hF.trans hE)
  large F hF := h.large F (hF.trans hE)

/-- Removing a small set from a spread out set does not change its accumulation points. -/
theorem SpreadOut.acc_diff {D N : Set X} (h : SpreadOut κ S D) (hN : #(D ∩ N : Set X) < κ) :
    acc S (D \ N) = acc S D := by
  conv_rhs => rw [← inter_union_sdiff D N, acc_union, h.small _ inter_subset_left hN, empty_union]

/-- Neighbourhoods of accumulation points of a spread out set contain many of its points. -/
theorem SpreadOut.le_inter {D U : Set X} (h : SpreadOut κ S D) (hU : IsOpen U) {x : X}
    (hx : x ∈ acc S D) (hxU : x ∈ U) : κ ≤ #(U ∩ D : Set X) := by
  by_contra! hlt
  have := acc_inter_open hU hx hxU
  rw [h.small _ inter_subset_right hlt] at this
  exact this

/-- A point outside the closure of a set has a neighbourhood whose closure misses that closure. -/
theorem exists_open_disjoint_closure [RegularSpace X] {E : Set X} {x : X} (hx : x ∉ closure E) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ Disjoint (closure U) (closure E) := by
  obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds (show x ∈ (closure E)ᶜ from hx))
  exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.mpr ht,
    disjoint_left.mpr fun y hy ↦ hts (closure_minimal interior_subset htc hy)⟩

/-- The part added to the set with label `j` for the pair `p` of a spread out set and a label. -/
def part (S : Set X) (p : Set X × Bool) (j : Bool) : Set X := if p.2 = j then p.1 else acc S p.1

theorem part_self (S D : Set X) (j : Bool) : part S (D, j) j = D := ite_eq_left rfl

theorem part_not (S D : Set X) (j : Bool) : part S (D, j) (!j) = acc S D :=
  ite_eq_right (by cases j <;> simp)

theorem acc_empty (S : Set X) : acc S ∅ = ∅ := by
  ext x
  simp [acc, AccPt]

theorem part_subset {p : Set X × Bool} (hp : p.1 ⊆ S) (j : Bool) : part S p j ⊆ S := by
  unfold part
  split_ifs
  exacts [hp, acc_subset S _]

/-- If `S` has at most `κ` points and densely many of them are accumulation points of spread out
sets, then `S` has two disjoint dense subsets. -/
theorem res_two_of_spreadOut [RegularSpace X] (hκ : κ.IsRegular) (hS : #S ≤ κ)
    (hd : ∀ U, IsOpen U → (U ∩ S).Nonempty → ∃ D, SpreadOut κ S D ∧ (U ∩ acc S D).Nonempty) :
    Res (Fin 2) S := by
  classical
  let Y : Set X := {y | ∃ D, SpreadOut κ S D ∧ y ∈ acc S D}
  have hYS : Y ⊆ S := fun y ⟨D, _, hy⟩ ↦ hy.1
  have hSY : S ⊆ closure Y := fun x hx ↦ mem_closure_iff.mpr fun U hU hxU ↦ by
    obtain ⟨D, hD, y, hyU, hy⟩ := hd U hU ⟨x, hxU, hx⟩
    exact ⟨y, hyU, D, hD, hy⟩
  rcases Y.eq_empty_or_nonempty with hY | hY
  · rw [hY, closure_empty, subset_empty_iff] at hSY
    exact ⟨fun _ ↦ ∅, fun _ _ _ ↦ disjoint_empty _, fun _ ↦ by simp [hSY]⟩
  have : Nonempty Y := hY.to_subtype
  obtain ⟨y, hy⟩ : ∃ y : κ.ord.ToType → Y, Surjective y := by
    have : #Y ≤ #κ.ord.ToType := by
      rw [mk_ord_toType]
      exact (mk_le_mk_of_subset hYS).trans hS
    obtain ⟨f⟩ := this
    exact ⟨invFun f, invFun_surjective f.injective⟩
  have hIio : ∀ a : κ.ord.ToType, #(Iio a) < κ := fun a ↦ by
    simpa using mk_Iio_lt a (by simp)
  let E : κ.ord.ToType → (κ.ord.ToType → Set X × Bool) → Bool → Set X := fun a G j ↦
    ⋃ b ∈ Iio a, part S (G b) j
  obtain ⟨F, hF⟩ := exists_recursion (ι := κ.ord.ToType) (β := Set X × Bool)
    (fun a G p ↦ (p.1 = ∅ ∨ SpreadOut κ S p.1) ∧ Disjoint (part S p true) (part S p false) ∧
      (∀ b < a, ∀ j, Disjoint (part S (G b) j) (part S p (!j))) ∧
      ∀ j, (y a).val ∈ closure (part S p j ∪ E a G j))
    (by
      rintro a G G' h p ⟨h₁, h₂, h₃, h₄⟩
      refine ⟨h₁, h₂, fun b hb ↦ by rw [← h b hb]; exact h₃ b hb, fun j ↦ ?_⟩
      have : E a G' j = E a G j := iUnion₂_congr fun b hb ↦ by rw [h b hb]
      rw [this]
      exact h₄ j)
    (by
      intro a G hG
      by_cases h : ∀ j, (y a).val ∈ closure (E a G j)
      · refine ⟨(∅, true), Or.inl rfl, ?_, fun b _ j ↦ ?_, fun j ↦
          closure_mono subset_union_right (h j)⟩
        · rw [part_self]
          exact empty_disjoint _
        · have : part S (∅, true) (!j) = ∅ := by
            cases j
            exacts [part_self .., (part_not S ∅ true).trans (acc_empty S)]
          rw [this]
          exact disjoint_empty _
      push Not at h
      obtain ⟨j, hj⟩ := h
      obtain ⟨U, hU, hyU, hUE⟩ := exists_open_disjoint_closure hj
      obtain ⟨D, hD, hyD⟩ := (y a).property
      have hEj : ∀ b < a, part S (G b) j ⊆ E a G j := fun b hb ↦
        subset_biUnion_of_mem (u := fun b ↦ part S (G b) j) hb
      have hpart : ∀ b < a, Disjoint (closure U) (closure (part S (G b) j)) := fun b hb ↦
        hUE.mono_right (closure_mono (hEj b hb))
      have hsm : ∀ b ∈ Iio a, #(U ∩ D ∩ (G b).1 : Set X) < κ := by
        intro b hb
        by_contra! hle
        by_cases hbj : (G b).2 = j
        · have hp : part S (G b) j = (G b).1 := ite_eq_left hbj
          obtain ⟨x, hx⟩ := mk_ne_zero_iff.mp (hκ.pos.trans_le hle).ne'
          exact disjoint_left.mp (hpart b hb) (subset_closure hx.1.1)
            (subset_closure (by rw [hp]; exact hx.2))
        · have hp : part S (G b) j = acc S (G b).1 := ite_eq_right hbj
          rcases (hG b hb).1 with h0 | hGb
          · rw [h0, inter_empty, mk_eq_zero] at hle
            exact hκ.pos.not_ge hle
          obtain ⟨x, hx⟩ := hGb.large _ inter_subset_right hle
          refine disjoint_left.mp (hpart b hb)
            (closure_mono (inter_subset_left.trans inter_subset_left) (acc_subset_closure S _ hx))
            (subset_closure ?_)
          rw [hp]
          exact acc_mono S inter_subset_right hx
      let N : Set X := ⋃ b ∈ Iio a, (G b).1
      have hN : #(U ∩ D ∩ N : Set X) < κ := by
        rw [inter_iUnion₂]
        exact (card_biUnion_lt_iff_forall_of_isRegular hκ (hIio a)).mpr hsm
      have hUD : SpreadOut κ S (U ∩ D) :=
        hD.mono inter_subset_right (hD.le_inter hU hyD hyU)
      have hk : κ ≤ #((U ∩ D) \ N : Set X) := by
        by_contra! hlt
        have := mk_union_le (U ∩ D ∩ N) ((U ∩ D) \ N)
        rw [inter_union_sdiff] at this
        exact (hUD.le.trans this).not_gt (add_lt_of_lt hκ.aleph0_le hN hlt)
      have hnew : SpreadOut κ S ((U ∩ D) \ N) := hUD.mono sdiff_subset hk
      have hynew : (y a).val ∈ acc S ((U ∩ D) \ N) := by
        rw [hUD.acc_diff hN]
        exact acc_inter_open hU hyD hyU
      have haccU : acc S ((U ∩ D) \ N) ⊆ closure U := (acc_subset_closure S _).trans
        (closure_mono (sdiff_subset.trans inter_subset_left))
      refine ⟨((U ∩ D) \ N, j), Or.inr hnew, ?_, fun b hb i ↦ ?_, fun i ↦ ?_⟩
      · cases j
        · exact (part_not S _ false) ▸ (part_self S ((U ∩ D) \ N) false) ▸ hnew.disjoint.symm
        · exact (part_not S _ true) ▸ (part_self S ((U ∩ D) \ N) true) ▸ hnew.disjoint
      · by_cases hij : i = j
        · subst hij
          rw [part_not]
          exact ((hpart b hb).mono haccU subset_closure).symm
        · obtain rfl : i = !j := by cases i <;> cases j <;> simp_all
          rw [Bool.not_not, part_self]
          by_cases hbj : (G b).2 = !j
          · have hp : part S (G b) (!j) = (G b).1 := ite_eq_left hbj
            rw [hp]
            exact disjoint_left.mpr fun x hx hx' ↦ hx'.2 (mem_biUnion hb hx)
          · have hp : part S (G b) (!j) = acc S (G b).1 := ite_eq_right hbj
            have hp' : part S (G b) j = (G b).1 := ite_eq_left (by
              cases h : (G b).2 <;> cases j <;> simp_all)
            rw [hp]
            refine ((hpart b hb).mono (sdiff_subset.trans (inter_subset_left.trans
              subset_closure)) ?_).symm
            rw [hp']
            exact acc_subset_closure S _
      · by_cases hij : i = j
        · subst hij
          rw [part_self]
          exact closure_mono subset_union_left (acc_subset_closure S _ hynew)
        · obtain rfl : i = !j := by cases i <;> cases j <;> simp_all
          rw [part_not]
          exact subset_closure (Or.inl hynew))
  have hFS : ∀ a j, part S (F a) j ⊆ S := fun a j ↦ part_subset (by
    rcases (hF a).1 with h | h
    · rw [h]
      exact empty_subset _
    · exact h.subset) j
  have hdense : ∀ j, S ⊆ closure (⋃ a, part S (F a) j) := fun j ↦
    hSY.trans (closure_minimal (fun x hx ↦ by
      obtain ⟨a, ha⟩ := hy ⟨x, hx⟩
      have := (hF a).2.2.2 j
      rw [ha] at this
      exact closure_mono (union_subset (subset_iUnion (fun a ↦ part S (F a) j) a)
        (iUnion₂_subset fun b _ ↦ subset_iUnion (fun a ↦ part S (F a) j) b)) this)
      isClosed_closure)
  refine (Res.one (⋃ a, part S (F a) true)).succ (B := ⋃ a, part S (F a) false) ?_
    (iUnion_subset fun a ↦ hFS a _) (iUnion_subset fun a ↦ hFS a _) (hdense _) (hdense _)
  rw [disjoint_iUnion_left]
  intro a
  rw [disjoint_iUnion_right]
  intro b
  rcases lt_trichotomy a b with h | rfl | h
  · exact (hF b).2.2.1 a h true
  · exact (hF a).2.1
  · exact ((hF a).2.2.1 b h false).symm

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
