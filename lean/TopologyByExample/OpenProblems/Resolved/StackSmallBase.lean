/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StackSmall
import Mathlib.Tactic

/-!
# Small inductive dimension of the constructed space, continued

We construct the neighbourhoods of the points of the base and of the first pieces, and conclude that
the constructed space has small inductive dimension at most two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions TopologyByExample.OpenProblems.Resolved.Splits

namespace Stack

open Tails

variable (A : Stack)

/-- Neighbourhoods of the points of the first pieces. -/
theorem exists_nhds_first (hS : SmallInductiveDimLe 2 A.S) {a : Rank A.T1} {i : A.Idx} {q : A.Fib i}
    {O : Set A.K1} (hO : IsOpen O) (hk : pt A.gQ a i q ∈ O) :
    ∃ (U V : Set A.K1) (E : Set A.K0), IsOpen U ∧ IsClosed V ∧ pt A.gQ a i q ∈ U ∧ U ⊆ V ∧ V ⊆ O ∧
      IsClopen E ∧ A.cover ⁻¹' U ⊆ E ∧ E ⊆ A.cover ⁻¹' V ∧ Cut 2 (V \ U) := by
  have hf := isClosedEmbedding_pt (T := A.T1) A.continuous_gQ a i
  let f : Iic a × A.Fib i → A.K1 := fun p ↦ pt A.gQ p.1.val i p.2
  have : CompactSpace (Iic a) := isCompact_iff_compactSpace.1 (Rank.isCompact_Iic a)
  let e : Iic a × A.Fib i → (Iic a × A.N i) × A.S := fun p ↦ ((p.1, p.2.val.1), p.2.val.2)
  have he : IsClosedEmbedding e := Continuous.isClosedEmbedding (by fun_prop) fun p q h ↦ by
    simp only [e, Prod.mk.injEq] at h
    exact Prod.ext h.1.1 (Subtype.ext (Prod.ext h.1.2 h.2))
  let x₀ : Iic a × A.Fib i := (⟨a, mem_Iic.2 le_rfl⟩, q)
  have h1 : f ⁻¹' O ∈ 𝓝 x₀ := (hO.preimage hf.continuous).mem_nhds hk
  rw [he.isInducing.nhds_eq_comap, Filter.mem_comap] at h1
  obtain ⟨G, hG, hGO⟩ := h1
  obtain ⟨M, hM, N, hN, hMN⟩ := mem_nhds_prod_iff.1 hG
  obtain ⟨M', hM', hxM, hMM⟩ := exists_isClopen_mem_of_isOpen isOpen_interior
    (mem_interior_iff_mem_nhds.2 hM)
  obtain ⟨V, hV, hyV, hVN, hVc⟩ := exists_nhds_of_small hS isOpen_interior
    (mem_interior_iff_mem_nhds.2 hN)
  let U' : Set (Iic a × A.Fib i) := {p | (p.1, p.2.val.1) ∈ M' ∧ p.2.val.2 ∈ V}
  let V' : Set (Iic a × A.Fib i) := {p | (p.1, p.2.val.1) ∈ M' ∧ p.2.val.2 ∈ closure V}
  have hU' : IsOpen U' := (hM'.2.preimage (by fun_prop)).inter (hV.preimage (by fun_prop))
  have hV' : IsClosed V' :=
    (hM'.1.preimage (by fun_prop)).inter (isClosed_closure.preimage (by fun_prop))
  have hUV' : U' ⊆ V' := fun p hp ↦ ⟨hp.1, subset_closure hp.2⟩
  let E' (c : A.ι) : Set (Iic a × A.Dz (i, c)) :=
    {p | (p.1, A.cls i (A.restr _ p.2.1.val)) ∈ M' ∧ {z : A.C c | z.val ∈ V} ∈ p.2.2}
  have hE' (c) : IsClopen (E' c) := by
    refine IsClopen.inter
      (s := {p : Iic a × A.Dz (i, c) | (p.1, A.cls i (A.restr _ p.2.1.val)) ∈ M'})
      (t := {p : Iic a × A.Dz (i, c) | {z : A.C c | z.val ∈ V} ∈ p.2.2}) (hM'.preimage ?_) ?_
    · exact continuous_fst.prodMk ((A.continuous_cls i).comp ((A.continuous_restr _).comp
        (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))))
    · exact IsClopen.preimage ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩
        (continuous_snd.comp continuous_snd)
  let E : Set A.K0 := ⋃ c, (fun p : Iic a × A.Dz (i, c) ↦ pt A.gZ p.1.val (i, c) p.2) '' E' c
  refine ⟨f '' U', f '' V', E, isOpen_image_Iic hU', hf.isClosedMap _ hV',
    ⟨x₀, ⟨hxM, hyV⟩, rfl⟩, image_mono hUV', ?_, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact hGO (hMN ⟨interior_subset (hMM hp.1), interior_subset (hVN hp.2)⟩)
  · exact isClopen_iUnion_of_finite fun c ↦ isClopen_image_pt A.continuous_gZ (hE' c)
  · rintro κ ⟨p, hp, hpκ⟩
    rcases Tails.cases κ with ⟨k, rfl⟩ | ⟨b, ⟨i', c⟩, d, rfl⟩
    · exact (base_ne_pt hpκ.symm).elim
    · rw [cover_pt] at hpκ
      obtain ⟨h2, h3⟩ := pt_injective hpκ
      obtain ⟨rfl, h4⟩ := Sigma.mk.inj_iff.1 h3
      have h5 : p.2 = A.up (i, c) d := eq_of_heq h4
      refine mem_iUnion.2 ⟨c, (⟨b, h2 ▸ p.1.property⟩, d), ⟨?_, ?_⟩, rfl⟩
      · have h6 := hp.1
        rw [h5] at h6
        rwa [show p.1 = ⟨b, h2 ▸ p.1.property⟩ from Subtype.ext h2] at h6
      · have h6 := hp.2
        rw [h5] at h6
        exact le_nhds_ultraLim d.2 ((hV.preimage continuous_subtypeVal).mem_nhds h6)
  · rintro _ hκ
    obtain ⟨c, p, hp, rfl⟩ := mem_iUnion.1 hκ
    refine ⟨(p.1, A.up (i, c) p.2), ⟨hp.1, ?_⟩, (A.cover_pt _ _ _).symm⟩
    have h2 : ultraLim (A.C c) p.2.2 ∈ closure {z : A.C c | z.val ∈ V} :=
      mem_closure_iff_ultrafilter.2 ⟨_, hp.2, le_nhds_ultraLim _⟩
    have h3 : (ultraLim (A.C c) p.2.2).val ∈ closure V :=
      map_mem_closure continuous_subtypeVal h2 fun z hz ↦ hz
    exact h3
  · have h2 : Cut 2 {p : Iic a × A.Fib i | p.2.val.2 ∈ frontier V} := by
      refine cut_preimage he ((cut_prod_set (D := Iic a × A.N i) isClosed_frontier hVc).mono ?_)
      rintro _ ⟨p, hp, rfl⟩
      exact hp
    refine (cut_image hf h2).mono ?_
    rintro _ ⟨⟨p, hp, rfl⟩, h3⟩
    refine ⟨p, ?_, rfl⟩
    change p.2.val.2 ∈ frontier V
    rw [hV.frontier_eq]
    exact ⟨hp.2, fun h ↦ h3 ⟨p, ⟨hp.1, h⟩, rfl⟩⟩

theorem mem_cov {e : A.E} {n : A.N (.inr e)} (hn : A.nu (.inr e) n ∈ A.om e) (c : A.ι) :
    n ∈ A.cov (.inr e) c := by
  obtain ⟨x, rfl⟩ := A.surjective_cls _ n
  obtain ⟨z, hz, hzp⟩ := A.exists_sec e _ hn none
  refine ⟨⟨(z, x.val.2), fun n ↦ ?_⟩, .inl hz, A.cls_eq.2 (.inr ⟨hzp, ?_⟩)⟩
  · change A.π z ∈ _
    rw [hzp]
    exact x.property n
  · change A.π z ∈ _
    rw [hzp]
    exact hn

/-- The set which contains the frontiers of the neighbourhoods of the points of the base. -/
def rim (Φ : Finset A.E) (l : A.E → A.ι) : Set A.K1 :=
  {x | (∃ e ∈ Φ, ∃ k ∈ A.om e, x = base _ k) ∨ ∃ a, ∃ e ∈ Φ, ∃ q : A.Fib (.inr e),
    A.nu _ q.val.1 ∈ A.om e ∧ q.val.2 ∈ A.C (l e) ∧ x = pt A.gQ a (.inr e) q}

theorem cut_rim (h0 : ∀ e, Cut 1 (A.om e)) (Φ : Finset A.E) (l : A.E → A.ι) :
    Cut 2 (A.rim Φ l) := by
  let R : Set A.K := ⋃ e ∈ Φ, A.om e
  have hR : IsClosed R := Φ.finite_toSet.isClosed_biUnion fun e _ ↦ A.isClosed_om e
  have : CompactSpace R := isCompact_iff_compactSpace.1 hR.isCompact
  have : TotallyDisconnectedSpace R := totallyDisconnectedSpace_subtype_iff.2
    ((cut_one_iff hR).1 (cut_one_biUnion_finset Φ (fun e _ ↦ A.isClosed_om e) fun e _ ↦ h0 e))
  let N' (e : Φ) : Type := {n : A.N (.inr e.val) // A.nu _ n ∈ A.om e.val}
  let _ (e : Φ) : TopologicalSpace (N' e) := instTopologicalSpaceSubtype
  have (e : Φ) : T2Space (N' e) := inferInstanceAs (T2Space (Subtype _))
  have (e : Φ) : TotallyDisconnectedSpace (N' e) :=
    inferInstanceAs (TotallyDisconnectedSpace (Subtype _))
  have (e : Φ) : CompactSpace (N' e) := isCompact_iff_compactSpace.1
    ((A.isClosed_om e.val).preimage (A.continuous_nu _)).isCompact
  let ν (e : Φ) (n : N' e) : R := ⟨A.nu _ n.val, mem_iUnion₂.2 ⟨e.val, e.property, n.property⟩⟩
  have hν (e : Φ) : Continuous (ν e) :=
    ((A.continuous_nu _).comp continuous_subtypeVal).subtype_mk _
  have h1 : Cut 2 (univ : Set (Tails A.T1 fun (e : Φ) (d : N' e × A.C (l e.val)) ↦ ν e d.1)) := by
    refine (splitCut_map (T := A.T1) (N := N') (C := fun e : Φ ↦ A.C (l e.val)) (ν := ν)
      (G₀ := Empty) (N₀ := fun _ ↦ Empty) (C₀ := fun _ ↦ Empty)
      (ν₀ := fun _ ↦ id) (h := Empty.elim) (n := fun _ ↦ Empty.elim) (γ := fun _ ↦ Empty.elim)
      hν (fun _ ↦ continuous_id) (fun e ↦ A.cut_space (l e.val))
      (fun _ ↦ continuous_of_const fun x ↦ x.elim)
      (fun _ O _ ↦ ⟨∅, isClopen_empty, fun x ↦ x.elim, fun x ↦ x.elim⟩) (fun _ d ↦ d.1.elim)
      fun U V hU hV hUV ↦ ?_).cut
    obtain ⟨V', hV', h2, h3⟩ := exists_clopen_of_closed_subset_open hU hV.isOpen_compl
      (hUV.subset_compl_right)
    refine ⟨V', V'ᶜ, hV'.1, hV'.compl.1, union_compl_self _,
      Set.disjoint_left.2 fun x hx hx' ↦ h3 hx hx', disjoint_compl_left_iff_subset.2 h2, ?_, ∅,
      fun e ↦ ν e ⁻¹' V', isClopen_empty, fun x ↦ x.elim, fun x ↦ x.elim,
      fun e ↦ ⟨hV'.preimage (hν e), fun _ h ↦ h, fun _ h ↦ h, fun x ↦ x.elim⟩⟩
    rw [inter_compl_self]
    exact cut_one_of_totallyDisconnected isClosed_empty
  let j : (Tails A.T1 fun (e : Φ) (d : N' e × A.C (l e.val)) ↦ ν e d.1) → A.K1 :=
    Tails.map Subtype.val (fun e ↦ .inr e.val) (fun e d ↦ ⟨(d.1.val, d.2.val), l e.val,
      A.mem_cov d.1.property _, d.2.property⟩) fun _ _ ↦ rfl
  have hj : IsClosedEmbedding j := by
    have : CompactSpace (Tails A.T1 fun (e : Φ) (d : N' e × A.C (l e.val)) ↦ ν e d.1) :=
      Tails.compactSpace fun e ↦ (hν e).comp continuous_fst
    refine Continuous.isClosedEmbedding (Tails.continuous_map A.continuous_gQ continuous_subtypeVal
      (fun e ↦ .subtype_mk ((continuous_subtypeVal.comp continuous_fst).prodMk
        (continuous_subtypeVal.comp continuous_snd)) _) fun Ψ ↦ ?_) ?_
    · exact Set.toFinite _
    · refine Tails.map_injective Subtype.val_injective
        (fun e e' h ↦ Subtype.ext (Sum.inr_injective h)) fun e p q h ↦ ?_
      have h2 := Prod.ext_iff.1 (congrArg Subtype.val h)
      exact Prod.ext (Subtype.ext h2.1) (Subtype.ext h2.2)
  refine (cut_image hj h1).mono ?_
  rintro x (⟨e, he, k, hk, rfl⟩ | ⟨a, e, he, q, hq1, hq2, rfl⟩)
  · exact ⟨base _ ⟨k, mem_iUnion₂.2 ⟨e, he, hk⟩⟩, mem_univ _, rfl⟩
  · exact ⟨pt _ a ⟨e, he⟩ (⟨q.val.1, hq1⟩, ⟨q.val.2, hq2⟩), mem_univ _, Tails.map_pt _ _ _⟩

/-- Neighbourhoods of the points of the base. -/
theorem exists_nhds_zero (hA : A.Near) {p : A.K} {O : Set A.K1} (hO : IsOpen O)
    (hk : base A.gQ p ∈ O) :
    ∃ (U V : Set A.K1) (E : Set A.K0), IsOpen U ∧ IsClosed V ∧ base A.gQ p ∈ U ∧ U ⊆ V ∧ V ⊆ O ∧
      IsClopen E ∧ A.cover ⁻¹' U ⊆ E ∧ E ⊆ A.cover ⁻¹' V ∧ Cut 2 (V \ U) := by
  obtain ⟨O₁, hO₁, b, Ψ, hb⟩ := mem_nhds_base.1 (hO.mem_nhds hk)
  obtain ⟨U, Φ, l, hU, hpU, hUO, hUl⟩ := hA.nhds p (interior O₁) isOpen_interior
    (mem_interior_iff_mem_nhds.2 hO₁)
  have hbox := isClopen_box (T := A.T1) (g := A.gQ) b Ψ
  let R (i : A.Idx) : Set (A.Fib i) := {q | q.val.1 ∈ A.cls i '' {x | x.val.1 ∉ U}}
  let V (i : A.Idx) : Set (A.Fib i) :=
    {q | ∃ c, q.val.1 ∈ A.cls i '' {x | x.val.1 ∈ U ∩ A.win i c} ∧ q.val.2 ∈ A.C c}
  have hcl {i : A.Idx} {G : Set A.Z} (hG : IsClosed G) :
      IsClosed (A.cls i '' {x | x.val.1 ∈ G}) :=
    ((hG.preimage (by fun_prop : Continuous fun x : A.Zs (A.side i) ↦ x.val.1)).isCompact.image
      (A.continuous_cls i)).isClosed
  have hR (i) : IsClosed (R i) := (hcl hU.compl.1).preimage (by fun_prop)
  have hV (i) : IsClosed (V i) := by
    have h : V i = ⋃ c, {q : A.Fib i | q.val.1 ∈ A.cls i '' {x | x.val.1 ∈ U ∩ A.win i c}} ∩
        {q : A.Fib i | q.val.2 ∈ A.C c} := by
      ext q
      simp [V]
    rw [h]
    exact isClosed_iUnion_of_finite fun c ↦
      ((hcl (hU.1.inter (A.isClopen_win i c).1)).preimage (by fun_prop)).inter
        ((A.isClosed_C c).preimage (by fun_prop))
  have hSR := isClosed_spread (T := A.T1) (P := A.π '' Uᶜ) (R := R) A.continuous_gQ
    (hU.compl.1.isCompact.image A.continuous_π).isClosed hR (by
      rintro i q ⟨x, hx, hxq⟩
      exact ⟨x.val.1, hx, congrArg (A.nu i) hxq⟩)
  have hSV := isClosed_spread (T := A.T1) (P := A.π '' U) (R := V) A.continuous_gQ
    (hU.1.isCompact.image A.continuous_π).isClosed hV (by
      rintro i q ⟨c, ⟨x, hx, hxq⟩, -⟩
      exact ⟨x.val.1, hx.1, congrArg (A.nu i) hxq⟩)
  have hUV : (spread A.gQ (A.π '' Uᶜ) R)ᶜ ∩ (box A.gQ b Ψ)ᶜ ⊆
      spread A.gQ (A.π '' U) V ∩ (box A.gQ b Ψ)ᶜ := by
    rintro x ⟨hx, hxb⟩
    refine ⟨?_, hxb⟩
    rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, q, rfl⟩
    · obtain ⟨z, rfl⟩ := A.surjective_π k
      exact base_mem_spread.2 ⟨z, not_not.1 fun h ↦ hx (base_mem_spread.2 ⟨z, h, rfl⟩), rfl⟩
    · obtain ⟨c, ⟨y, hy, hyq⟩, hc⟩ := q.property
      refine pt_mem_spread.2 ⟨c, ⟨y, ⟨not_not.1 fun h ↦ hx (pt_mem_spread.2 ⟨y, h, hyq⟩), hy⟩, hyq⟩,
        hc⟩
  refine ⟨_, _, {κ | (proj κ).val.1 ∈ U} ∩ (A.cover ⁻¹' box A.gQ b Ψ)ᶜ,
    hSR.isOpen_compl.inter hbox.compl.2, hSV.inter hbox.compl.1, ⟨fun h ↦ ?_, base_notMem_box⟩,
    hUV, ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨z, hz, hzp⟩ := base_mem_spread.1 h
    exact hz (hpU hzp)
  · rintro x ⟨hx, hxb⟩
    refine hb x (interior_subset ?_) hxb
    rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, q, rfl⟩
    · obtain ⟨z, hz, rfl⟩ := base_mem_spread.1 hx
      exact hUO hz
    · obtain ⟨c, ⟨y, hy, hyq⟩, -⟩ := pt_mem_spread.1 hx
      have h1 : A.gQ i q = A.π y.val.1 := (congrArg (A.nu i) hyq).symm
      rw [proj_pt, h1]
      exact hUO hy.1
  · refine IsClopen.inter (s := {κ : A.K0 | (proj κ).val.1 ∈ U}) (hU.preimage ?_)
      (hbox.preimage A.continuous_cover).compl
    exact continuous_fst.comp (continuous_subtypeVal.comp continuous_proj)
  · rintro κ ⟨h1, h2⟩
    refine ⟨not_not.1 fun h ↦ h1 ?_, h2⟩
    rcases Tails.cases κ with ⟨k, rfl⟩ | ⟨a, ⟨i, c⟩, d, rfl⟩
    · exact base_mem_spread.2 ⟨_, h, rfl⟩
    · rw [cover_pt]
      exact pt_mem_spread.2 ⟨_, h, rfl⟩
  · rintro κ ⟨h1, h2⟩
    refine ⟨?_, h2⟩
    rcases Tails.cases κ with ⟨k, rfl⟩ | ⟨a, ⟨i, c⟩, d, rfl⟩
    · exact base_mem_spread.2 ⟨_, h1, rfl⟩
    · rw [cover_pt]
      exact pt_mem_spread.2 ⟨c, ⟨_, ⟨h1, d.1.property⟩, rfl⟩, (ultraLim (A.C c) d.2).property⟩
  · refine (A.cut_rim hA.cut_om Φ l).mono ?_
    rintro x ⟨⟨h1, h2⟩, h3⟩
    replace h3 : x ∈ spread A.gQ (A.π '' Uᶜ) R := not_not.1 fun h ↦ h3 ⟨h, h2⟩
    rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, q, rfl⟩
    · obtain ⟨z, hz, rfl⟩ := base_mem_spread.1 h1
      obtain ⟨z', hz', h4⟩ := base_mem_spread.1 h3
      obtain ⟨e, he, h5, -⟩ := hUl z hz z' hz' h4.symm
      exact .inl ⟨e, he, _, h5, rfl⟩
    · obtain ⟨c, ⟨y, hy, hyq⟩, hc⟩ := pt_mem_spread.1 h1
      obtain ⟨y', hy', hyq'⟩ := pt_mem_spread.1 h3
      rcases A.cls_eq.1 (hyq.trans hyq'.symm) with rfl | ⟨h4, h5⟩
      · exact (hy' hy.1).elim
      · obtain ⟨e, he, h6, h7⟩ := hUl _ hy.1 _ hy' h4
        rcases i with s | e'
        · exact h5.elim
        · obtain rfl : e' = e := by
            by_contra hne
            exact (A.disjoint_om e' e hne).le_bot ⟨h5, h6⟩
          have h8 : c = l e' := by
            rcases hy.2 with h | h
            · exact ((A.disjoint_sec e' _ _ (Option.some_ne_none _).symm).le_bot ⟨h, h7⟩).elim
            · by_contra hne
              exact (A.disjoint_sec e' _ _ fun h' ↦ hne (Option.some_injective _ h')).le_bot
                ⟨h, h7⟩
          refine .inr ⟨a, e', he, q, ?_, h8 ▸ hc, rfl⟩
          rw [← hyq]
          exact h5

/-- The constructed space has small inductive dimension at most two. -/
theorem small_next (hA : A.Near) (hS : SmallInductiveDimLe 2 A.S) :
    SmallInductiveDimLe 2 A.Next := by
  intro x O hO hx
  rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, _, ⟨κ, y⟩, rfl⟩
  · refine A.exists_nhds_base hO hx fun O' hO' hk ↦ ?_
    rcases Tails.cases k with ⟨p, rfl⟩ | ⟨a, i, q, rfl⟩
    · exact A.exists_nhds_zero hA hO' hk
    · exact A.exists_nhds_first hS hO' hk
  · exact A.exists_nhds_last hS hO hx

end Stack

end TopologyByExample.OpenProblems.Resolved
