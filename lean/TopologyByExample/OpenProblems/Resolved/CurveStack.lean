/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveSpace
public import TopologyByExample.OpenProblems.Resolved.CurveForce
public import TopologyByExample.OpenProblems.Resolved.StackLower
public import TopologyByExample.OpenProblems.Resolved.Separators
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import Mathlib.Tactic

/-!
# The step of the construction, based on the curve

We verify that the curve, together with two sequences of partitions in general position, satisfies
all requirements for one step of the construction, for each space with a finite closed cover.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Curve

open ClosedUnions Solutions.TbeOp1242

variable {ι : Type} {M q : ℕ} [Finite ι]

instance : MetrizableSpace (Crv ι M q) := by
  refine CompactHausdorff.compact_t2_gDelta_diagonal_metrizable ?_
  let f : Lim ι M q × Lim ι M q → Crv ι M q × Crv ι M q := Prod.map toCrv toCrv
  have hf : Continuous f := continuous_toCrv.prodMap continuous_toCrv
  have h : diagonal (Crv ι M q) = ⋂ n, (f '' {p | Close n p.1 p.2}ᶜ)ᶜ := by
    ext ⟨a, b⟩
    obtain ⟨x, rfl⟩ := surjective_toCrv a
    obtain ⟨y, rfl⟩ := surjective_toCrv b
    rw [mem_iInter]
    constructor
    · rintro h n ⟨p, hp, h1⟩
      refine hp (toCrv_eq_iff_close.1 ?_ n)
      exact (Prod.ext_iff.1 h1).1.trans ((show toCrv x = toCrv y from h).trans
        (Prod.ext_iff.1 h1).2.symm)
    · exact fun h ↦ toCrv_eq_iff_close.2 fun n ↦ not_not.1 fun h1 ↦ h n ⟨(x, y), h1, rfl⟩
  rw [h]
  exact .iInter_of_isOpen fun n ↦
    ((isClopen_close n).compl.1.isCompact.image hf).isClosed.isOpen_compl

theorem small_crv [Nonempty ι] : SmallInductiveDimLe 1 (Crv ι M q) := by
  intro p O hO hp
  obtain ⟨U, Φ, l, hU, hpU, hUO, h⟩ := exists_near p hO hp
  have h1 : IsClosed (toCrv '' Uᶜ) := (hU.compl.1.isCompact.image continuous_toCrv).isClosed
  have h2 : IsClosed (toCrv '' U) := (hU.1.isCompact.image continuous_toCrv).isClosed
  have h3 : (toCrv '' Uᶜ)ᶜ ⊆ toCrv '' U := by
    intro x hx
    obtain ⟨z, rfl⟩ := surjective_toCrv x
    exact ⟨z, not_not.1 fun hz ↦ hx ⟨z, hz, rfl⟩, rfl⟩
  refine ⟨(toCrv '' Uᶜ)ᶜ, h1.isOpen_compl, ?_, h3.trans hUO.image_subset, ?_⟩
  · rintro ⟨z, hz, hzp⟩
    exact hz (hpU hzp)
  · have h4 : Cut 1 (frontier (toCrv '' Uᶜ)ᶜ) := by
      refine (Splits.cut_one_biUnion_finset Φ (fun g _ ↦ isClosed_omg g)
        fun g _ ↦ cut_omg g).mono fun x hx ↦ ?_
      rw [h1.isOpen_compl.frontier_eq, sdiff_compl] at hx
      obtain ⟨z, hz, rfl⟩ := closure_minimal h3 h2 hx.1
      obtain ⟨z', hz', h5⟩ := hx.2
      obtain ⟨e, he, h6, -⟩ := h z hz z' hz' h5.symm
      exact mem_iUnion₂.2 ⟨e, he, h6⟩
    exact smallInductiveDimLe_of_largeInductiveDimLe ((cut_succ_iff isClosed_frontier).1 h4)

/-- The points whose coordinates are finally equal to one given label. -/
def dummies (hq : 0 < q) : Set (Lim ι M q) := {z | ∃ n, ∀ i ≥ n, z i = diag (.inr ⟨0, hq⟩)}

theorem countable_dummies (hq : 0 < q) : (dummies (ι := ι) (M := M) hq).Countable := by
  have h : dummies (ι := ι) (M := M) hq = ⋃ n, {z | ∀ i ≥ n, z i = diag (.inr ⟨0, hq⟩)} := by
    ext z
    simp [dummies]
  rw [h]
  refine countable_iUnion fun n ↦ Set.Finite.countable ?_
  refine Finite.of_injOn (f := fun z ↦ atom z n) (t := univ) (mapsTo_univ _ _) ?_ finite_univ
  intro x hx y hy hxy
  funext i
  rcases lt_or_ge i n with hi | hi
  · exact atom_eq_iff.1 hxy i hi
  · exact (hx i hi).trans (hy i hi).symm

omit [Finite ι] in
theorem dummies_notMem (hq : 0 < q) {z : Lim ι M q} (hz : z ∈ dummies hq) (g : Org ι M q) :
    toCrv z ∉ omg g := by
  intro h
  obtain ⟨j, hj⟩ := mem_omg.1 h
  obtain ⟨n, hn⟩ := hz
  obtain ⟨e, h1, h2⟩ := hj (max n (g.1 + 1) + 1) (by omega)
  obtain ⟨e, m, rfl⟩ := exists_copy (e := e) (by rw [h1]; omega)
  have h3 := (atom_copy.1 h2).2.symm.trans (hn _ (le_max_left _ _))
  exact Sum.inl_ne_inr (diag_injective h3)

omit [Finite ι] in
theorem dense_dummies (hq : 0 < q) {G : Set (Lim ι M q)} (hG : IsOpen G) (hne : G.Nonempty) :
    ∃ z ∈ G, z ∈ dummies hq := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hG z hz
  obtain ⟨y, hy, hyn⟩ := surjective_atom (fun _ ↦ diag (.inr ⟨0, hq⟩)) (I.sup id + 1)
    (atom z (I.sup id + 1))
  refine ⟨y, hI fun i hi ↦ ?_, _, hyn⟩
  rw [atom_eq_iff.1 hy i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
  exact (hu i hi).2

omit [Finite ι] in
theorem disjoint_lab {s s' : Set (Fin q)} (h : Disjoint s s') :
    Disjoint (toCrv '' lab (ι := ι) (M := M) s) (toCrv '' lab s') := by
  refine disjoint_left.2 ?_
  rintro _ ⟨x, hxs, rfl⟩ ⟨y, hys, hxy⟩
  obtain ⟨i, hi, hx⟩ : ∃ i ∈ s, x 0 = diag (.inr i) := mem_lab.1 hxs
  obtain ⟨i', hi', hy⟩ : ∃ i ∈ s', y 0 = diag (.inr i) := mem_lab.1 hys
  have hii : i ≠ i' := fun h1 ↦ h.le_bot ⟨hi, h1 ▸ hi'⟩
  have hne : x 0 ≠ y 0 := by
    rw [hx, hy]
    exact fun h1 ↦ hii (Sum.inr_injective (diag_injective h1))
  rcases toCrv_eq.1 hxy.symm with rfl | ⟨⟨n, f⟩, j, j', h1⟩
  · exact hne rfl
  · obtain rfl : 0 = n := by
      by_contra hn
      exact hne (h1.apply_eq hn)
    have h2 := (pt_origin h1.left).2.symm.trans hx
    have h3 := (pt_origin h1.right).2.symm.trans hy
    have h4 := has_diag.1 (h2 ▸ has_pair.2 (.inl rfl))
    have h5 := has_diag.1 (h3 ▸ has_pair.2 (.inl rfl))
    exact hii (Sum.inr_injective (h4.symm.trans h5))

/-- Each space with a finite closed cover can be attached. -/
theorem exists_stack (S : Type) [TopologicalSpace S] [CompactSpace S] [T2Space S] [Nonempty S]
    {ι : Type} [Finite ι] {C : ι → Set S} (hC : ∀ c, IsClosed (C c)) (hCu : ⋃ c, C c = univ)
    (hC2 : ∀ c, Cut 2 (C c)) :
    ∃ A : Stack, ∃ (_ : A.S ≃ₜ S) (IA IB : Set A.Z), A.Near ∧ A.Force IA IB ∧ IsClosed IA ∧
      IsClosed IB ∧ Disjoint (A.π '' IA) (A.π '' IB) ∧ Nonempty A.K := by
  have hι : Nonempty ι := by
    obtain ⟨c, -⟩ := mem_iUnion.1 (hCu.ge (mem_univ (Classical.arbitrary S)))
    exact ⟨c⟩
  set r := Nat.card ι with hr
  have hr0 : 0 < r := Nat.card_pos
  let M := 2 * r * (r + 1)
  let q := 2 * r + 2 * r
  have hq : 0 < q := by omega
  have hc : Cut 2 (univ : Set (Crv ι M q)) := Splits.cut_two_of_small small_crv
  obtain ⟨P, h1, h2, h3, h4, h5, h6, h7⟩ := Separators.exists_separators hc
    (om := omg (ι := ι) (M := M) (q := q)) isClosed_omg cut_omg
    ((countable_dummies (ι := ι) (M := M) hq).image toCrv)
  let A : Stack :=
    { Z := Lim ι M q
      K := Crv ι M q
      E := Org ι M q
      ι := ι
      S := S
      π := toCrv
      sec := sct
      om := omg
      P := P
      C := C
      continuous_π := continuous_toCrv
      surjective_π := surjective_toCrv
      isClopen_sec := isClopen_sct
      disjoint_sec := fun e j j' h ↦ disjoint_left.2 fun x hx hx' ↦ h (sct_unique hx hx')
      isClosed_om := isClosed_omg
      disjoint_om := fun _ _ ↦ disjoint_omg
      exists_sec := fun _ p hp j ↦ by
        obtain ⟨x, hx, rfl⟩ := hp
        obtain ⟨y, hy⟩ := pt_exists_rel hx j
        exact ⟨y, pt_subset_sct hy.right, (toCrv_eq.2 (.inr ⟨_, _, _, hy⟩)).symm⟩
      mem_sec := fun e z hz ↦ (mem_omg.1 hz).imp fun j h ↦ pt_subset_sct h
      unique_sec := fun e j z hz z' hz' h hp ↦ eq_of_sct h hp hz hz'
      injOn_π := fun z z' h hp ↦ (toCrv_eq.1 h).resolve_right fun ⟨g, j, j', h1⟩ ↦
        hp g (mem_omg.2 ⟨j, h1.left⟩)
      isClosed_P := h1
      union_P := h2
      exists_P := h3
      cut_P := h4
      om_P := h5
      P_P := h6
      isClosed_C := hC
      iUnion_C := hCu
      cut_C := hC2 }
  let s : Set (Fin q) := range (Fin.castAdd (2 * r))
  let s' : Set (Fin q) := range (Fin.natAdd (2 * r))
  have hs : 2 * r ≤ s.ncard := by
    rw [show ncard _ = ncard (range _) from rfl, ← image_univ,
      ncard_image_of_injective _ (Fin.castAdd_injective _ _), ncard_univ,
      Nat.card_fin]
  have hs' : 2 * r ≤ s'.ncard := by
    rw [show ncard _ = ncard (range _) from rfl, ← image_univ,
      ncard_image_of_injective _ (Fin.natAdd_injective _ _), ncard_univ,
      Nat.card_fin]
  have hss : Disjoint s s' := by
    refine disjoint_left.2 ?_
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    have h1 := congrArg Fin.val h
    rw [Fin.val_natAdd, Fin.val_castAdd] at h1
    omega
  refine ⟨A, Homeomorph.refl S, lab s, lab s', ⟨cut_omg, fun p O hO hp ↦ exists_near p hO hp⟩,
    ⟨fun G hG hne ↦ ?_, fun W hW h8 h9 ↦ ?_⟩, isClosed_lab _, isClosed_lab _, disjoint_lab hss,
    ⟨toCrv fun _ ↦ diag (.inr ⟨0, hq⟩)⟩⟩
  · obtain ⟨z, hz, hzd⟩ := dense_dummies hq hG hne
    exact ⟨z, hz, dummies_notMem hq hzd, fun s n ↦ h7 s n _ ⟨z, hzd, rfl⟩⟩
  · obtain ⟨g, z, hz, h⟩ := exists_bad_thread le_rfl hs hs' hW h8 h9
    have hzg : toCrv z ∈ omg g := mem_omg.2 ⟨_, hz⟩
    have h0 : ∀ y ∈ sct g none, toCrv y = toCrv z → y = z := fun y hy h10 ↦
      eq_of_sct h10 (h10 ▸ hzg) hy (pt_subset_sct hz)
    have hj : ∀ c, ∀ y ∈ sct g (some c), toCrv y = toCrv z → ¬(z ∈ W ↔ y ∈ W) := by
      intro c y hy h10
      obtain ⟨y', hy'⟩ := pt_exists_rel hz (some c)
      have h11 : y = y' := eq_of_sct (h10.trans (toCrv_eq.2 (.inr ⟨_, _, _, hy'⟩))) (h10 ▸ hzg) hy
        (pt_subset_sct hy'.right)
      exact h11 ▸ h c y' hy'
    refine ⟨g, toCrv z, hzg, ?_⟩
    by_cases hzW : z ∈ W
    · exact .inl ⟨fun y hy h10 ↦ h0 y hy h10 ▸ hzW, fun c y hy h10 h11 ↦
        hj c y hy h10 ⟨fun _ ↦ h11, fun _ ↦ hzW⟩⟩
    · exact .inr ⟨fun y hy h10 ↦ h0 y hy h10 ▸ hzW, fun c y hy h10 ↦ not_not.1 fun h11 ↦
        hj c y hy h10 ⟨fun h ↦ (hzW h).elim, fun h ↦ (h11 h).elim⟩⟩

end TopologyByExample.OpenProblems.Resolved.Curve
