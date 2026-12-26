/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CurveStack
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.GridDegree
import TopologyByExample.OpenProblems.Resolved.DimGridSpace
import TopologyByExample.OpenProblems.Resolved.StackSmall
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Tactic

/-!
# The quotient of the interval

The threads of the curve are finite subsets of a zero-dimensional metrizable compact space. We embed
this space in the interval and identify the points of each thread. The quotient of the interval
contains the curve. It has small neighbourhoods whose rims consist of finitely many points outside
the curve and of points of finitely many exceptional sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions

/-- A quotient of the interval with exceptional fibres. -/
structure Pinch (ι : Type) where
  /-- The quotient. -/
  J : Type
  /-- The index set of the families of exceptional fibres. -/
  E : Type
  [tJ : TopologicalSpace J]
  [cJ : CompactSpace J]
  [mJ : MetrizableSpace J]
  /-- The projection. -/
  q : I → J
  /-- The zero-dimensional set which contains the nontrivial fibres. -/
  Z : Set I
  /-- The exceptional sets. -/
  om : E → Set J
  /-- The sectors. -/
  sec : E → Option ι → Set I
  /-- The first of the two sets which are to be separated. -/
  IA : Set J
  /-- The second of the two sets which are to be separated. -/
  IB : Set J
  continuous_q : Continuous q
  surjective_q : Function.Surjective q
  isClosed_Z : IsClosed Z
  dense_Z : ∀ O : Set I, IsOpen O → O.Nonempty → ∃ s ∈ O, s ∉ Z
  injOn_q : ∀ s ∉ Z, ∀ s', q s' = q s → s' = s
  isClosed_om : ∀ e, IsClosed (om e)
  cut_om : ∀ e, Cut 1 (om e)
  disjoint_om : ∀ e e', e ≠ e' → Disjoint (om e) (om e')
  exists_sec : ∀ e, ∀ p ∈ om e, ∀ o, ∃ z ∈ Z, z ∈ sec e o ∧ q z = p
  unique_sec : ∀ e o o', ∀ z ∈ sec e o, z ∈ sec e o' → o = o'
  near : ∀ (p : J) (O : Set J), IsOpen O → p ∈ O → ∀ D : Set I, D.Countable →
    ∃ (P Q : Set I) (Φ : Finset E) (l : E → ι), IsClosed P ∧ IsClosed Q ∧ P ∪ Q = univ ∧
      (∀ s ∈ Q, q s ≠ p) ∧ MapsTo q P O ∧ (P ∩ Q).Finite ∧ Disjoint (P ∩ Q) (Z ∪ D) ∧
        ∀ x ∈ Z ∩ P, ∀ x' ∈ Z ∩ Q, q x = q x' → ∃ e ∈ Φ, q x ∈ om e ∧ x ∈ sec e (some (l e))
  isClosed_IA : IsClosed IA
  isClosed_IB : IsClosed IB
  disjoint_I : Disjoint IA IB
  force : ∀ W W' : Set I, IsClosed W → IsClosed W' → Z ⊆ W ∪ W' → Disjoint (Z ∩ W) W' →
    (∀ z ∈ Z, q z ∈ IA → z ∈ W) → (∀ z ∈ Z, q z ∈ IB → z ∈ W') → ∃ e, ∃ p ∈ om e,
      ((∀ z ∈ Z, z ∈ sec e none → q z = p → z ∈ W) ∧
        ∀ c, ∀ z ∈ Z, z ∈ sec e (some c) → q z = p → z ∈ W') ∨
      ((∀ z ∈ Z, z ∈ sec e none → q z = p → z ∈ W') ∧
        ∀ c, ∀ z ∈ Z, z ∈ sec e (some c) → q z = p → z ∈ W)

attribute [instance] Pinch.tJ Pinch.cJ Pinch.mJ

namespace Pinch

section Construction

variable {Z K : Type} [TopologicalSpace Z] [CompactSpace Z] [TopologicalSpace K]

/-- The identification of points of the interval. -/
def glue (e : Z → I) (π : Z → K) (he : Function.Injective e) : Setoid I where
  r x y := x = y ∨ ∃ z z', e z = x ∧ e z' = y ∧ π z = π z'
  iseqv := by
    refine ⟨fun x ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨z, z', h1, h2, h3⟩)
      · exact .inl rfl
      · exact .inr ⟨z', z, h2, h1, h3.symm⟩
    · rintro x y w (rfl | ⟨z, z', h1, h2, h3⟩) (rfl | ⟨u, u', h4, h5, h6⟩)
      · exact .inl rfl
      · exact .inr ⟨u, u', h4, h5, h6⟩
      · exact .inr ⟨z, z', h1, h2, h3⟩
      · obtain rfl := he (h2.trans h4.symm)
        exact .inr ⟨z, u', h1, h5, h3.trans h6⟩

variable [T2Space K] {e : Z → I} {π : Z → K} (he : Function.Injective e)

theorem isClosed_glue (hc : Continuous e) (hπ : Continuous π) :
    IsClosed {p : I × I | glue e π he p.1 p.2} := by
  have h1 : IsClosed {p : Z × Z | π p.1 = π p.2} :=
    isClosed_eq (hπ.comp continuous_fst) (hπ.comp continuous_snd)
  have h2 := (h1.isCompact.image (hc.prodMap hc)).isClosed
  convert (isClosed_eq continuous_fst continuous_snd).union h2 using 1
  ext ⟨x, y⟩
  refine or_congr Iff.rfl ⟨?_, ?_⟩
  · rintro ⟨z, z', rfl, rfl, h⟩
    exact ⟨(z, z'), h, rfl⟩
  · rintro ⟨⟨z, z'⟩, h, h'⟩
    exact ⟨z, z', (Prod.ext_iff.1 h').1, (Prod.ext_iff.1 h').2, h⟩

theorem metrizableSpace_glue (hc : Continuous e) (hπ : Continuous π) :
    MetrizableSpace (Quotient (glue e π he)) := by
  have hcl := isClosed_glue he hc hπ
  have := t2Space_quotient (glue e π he) hcl
  refine CompactHausdorff.compact_t2_gDelta_diagonal_metrizable ?_
  obtain ⟨F, hF, -, hFu, -⟩ := hcl.isOpen_compl.exists_iUnion_isClosed
  let f : I × I → Quotient (glue e π he) × Quotient (glue e π he) :=
    Prod.map (Quotient.mk _) (Quotient.mk _)
  have hf : Continuous f := continuous_quotient_mk'.prodMap continuous_quotient_mk'
  have h : diagonal (Quotient (glue e π he)) = ⋂ n, (f '' F n)ᶜ := by
    ext ⟨a, b⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep a
    obtain ⟨y, rfl⟩ := Quotient.exists_rep b
    rw [mem_iInter]
    constructor
    · rintro h n ⟨p, hp, h1⟩
      have h2 : glue e π he p.1 p.2 := Quotient.exact
        ((Prod.ext_iff.1 h1).1.trans (Eq.trans h (Prod.ext_iff.1 h1).2.symm))
      exact hFu.le (mem_iUnion.2 ⟨n, hp⟩) h2
    · refine fun h ↦ Quotient.sound (not_not.1 fun h1 ↦ ?_)
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hFu.ge (show (x, y) ∈ _ from h1))
      exact h n ⟨(x, y), hn, rfl⟩
  rw [h]
  exact .iInter_of_isOpen fun n ↦ ((hF n).isCompact.image hf).isClosed.isOpen_compl

variable [T2Space Z] (hπs : Function.Surjective π)

/-- The inclusion of the curve in the quotient. -/
noncomputable def incl (p : K) : Quotient (glue e π he) :=
  Quotient.mk _ (e (Function.surjInv hπs p))

omit [TopologicalSpace Z] [CompactSpace Z] [TopologicalSpace K] [T2Space K] [T2Space Z] in
theorem incl_apply (z : Z) : incl he hπs (π z) = Quotient.mk _ (e z) :=
  Quotient.sound (.inr ⟨_, z, rfl, rfl, Function.surjInv_eq hπs _⟩)

omit [TopologicalSpace Z] [CompactSpace Z] [TopologicalSpace K] [T2Space K] [T2Space Z] in
theorem incl_injective : Function.Injective (incl (e := e) he hπs) := by
  intro x y h
  obtain ⟨z, rfl⟩ := hπs x
  obtain ⟨z', rfl⟩ := hπs y
  rw [incl_apply, incl_apply] at h
  rcases Quotient.exact h with h | ⟨u, u', h1, h2, h3⟩
  · rw [he h]
  · rwa [he h1, he h2] at h3

omit [T2Space Z] in
theorem continuous_incl (hc : Continuous e) (hπ : Continuous π) :
    Continuous (incl (e := e) he hπs) := by
  rw [(hπ.isClosedMap.isQuotientMap hπ hπs).continuous_iff]
  exact (continuous_quotient_mk'.comp hc).congr fun z ↦ (incl_apply he hπs z).symm

end Construction

/-- A product of a sequence of finite sets can be embedded in the interval. -/
theorem exists_embedding {X : ℕ → Type} [∀ n, TopologicalSpace (X n)] [∀ n, DiscreteTopology (X n)]
    [∀ n, Finite (X n)] : ∃ e : (∀ n, X n) → I, Continuous e ∧ Function.Injective e := by
  classical
  choose N f using fun n ↦ Finite.exists_equiv_fin (X n)
  let f' (n) := (f n).some
  let v : (∀ n, X n) → ℕ × ℕ → Bool := fun z m ↦ decide ((f' m.1 (z m.1)).val = m.2)
  let u : (∀ n, X n) → ℕ → Bool := fun z m ↦ v z m.unpair
  have hu : Continuous u := by
    refine continuous_pi fun m ↦ ?_
    exact (continuous_of_discreteTopology (f := fun x : X m.unpair.1 ↦
      decide ((f' m.unpair.1 x).val = m.unpair.2))).comp (continuous_apply _)
  have hui : Function.Injective u := by
    intro z z' h
    funext n
    have h1 (z) : u z (Nat.pair n (f' n (z n)).val) = v z (n, (f' n (z n)).val) :=
      congrArg (v z) (Nat.unpair_pair _ _)
    have h2 : v z' (n, (f' n (z n)).val) = v z (n, (f' n (z n)).val) :=
      (congrArg (v z') (Nat.unpair_pair _ _)).symm.trans ((congrFun h _).symm.trans (h1 z))
    have h3 : (f' n (z' n)).val = (f' n (z n)).val :=
      of_decide_eq_true (h2.trans (decide_eq_true rfl))
    exact (f' n).injective (Fin.ext h3.symm)
  refine ⟨fun z ↦ ⟨(cantorSetHomeomorphNatToBool.symm (u z)).val, cantorSet_subset_unitInterval
    (cantorSetHomeomorphNatToBool.symm (u z)).property⟩, ?_, fun z z' h ↦ hui ?_⟩
  · refine Continuous.subtype_mk ?_ _
    exact continuous_subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.continuous.comp hu)
  · exact cantorSetHomeomorphNatToBool.symm.injective
      (Subtype.ext (congrArg (fun x : I ↦ x.val) h))

open Curve in
/-- The quotient of the interval which belongs to the curve. -/
theorem exists_pinch (ι : Type) [Finite ι] [Nonempty ι] : Nonempty (Pinch ι) := by
  classical
  set r := Nat.card ι with hr
  have hr0 : 0 < r := Nat.card_pos
  let M := 2 * r * (r + 1)
  let k := 2 * r + 2 * r
  obtain ⟨e, hc, he⟩ := exists_embedding (X := Cell ι M k)
  let π : Lim ι M k → Crv ι M k := toCrv
  have hπ : Continuous π := continuous_toCrv
  have hπs : Function.Surjective π := surjective_toCrv
  let J := Quotient (glue e π he)
  have hJ : MetrizableSpace J := metrizableSpace_glue he hc hπ
  let q : I → J := Quotient.mk _
  have hq : Continuous q := continuous_quotient_mk'
  let κ : Crv ι M k → J := incl he hπs
  have hκi : Function.Injective κ := incl_injective he hπs
  have hκ : IsClosedEmbedding κ := (continuous_incl he hπs hc hπ).isClosedEmbedding hκi
  have hκe (z : Lim ι M k) : κ (π z) = q (e z) := incl_apply he hπs z
  have hZ : IsClosed (range e) := (hc.isClosedEmbedding he).isClosed_range
  have hinj : ∀ s ∉ range e, ∀ s', q s' = q s → s' = s := fun s hs s' h ↦
    (Quotient.exact h : glue e π he s' s).resolve_right fun ⟨_, z', _, h1, _⟩ ↦ hs ⟨z', h1⟩
  have hqz {z z' : Lim ι M k} : q (e z) = q (e z') ↔ π z = π z' := by
    rw [← hκe, ← hκe, hκi.eq_iff]
  let s : Set (Fin k) := range (Fin.castAdd (2 * r))
  let s' : Set (Fin k) := range (Fin.natAdd (2 * r))
  have hs : 2 * r ≤ s.ncard := by
    rw [show ncard _ = ncard (range _) from rfl, ← image_univ,
      ncard_image_of_injective _ (Fin.castAdd_injective _ _), ncard_univ, Nat.card_fin]
  have hs' : 2 * r ≤ s'.ncard := by
    rw [show ncard _ = ncard (range _) from rfl, ← image_univ,
      ncard_image_of_injective _ (Fin.natAdd_injective _ _), ncard_univ, Nat.card_fin]
  have hss : Disjoint s s' := by
    refine disjoint_left.2 ?_
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    have h1 := congrArg Fin.val h
    rw [Fin.val_natAdd, Fin.val_castAdd] at h1
    omega
  have hlab (u : Set (Fin k)) : IsClosed (κ '' (π '' lab u)) :=
    hκ.isClosedMap _ ((isClosed_lab u).isCompact.image hπ).isClosed
  have hlabm {u : Set (Fin k)} {z : Lim ι M k} (hz : z ∈ lab u) : q (e z) ∈ κ '' (π '' lab u) :=
    ⟨π z, ⟨z, hz, rfl⟩, hκe z⟩
  refine ⟨{
    J := J
    E := Org ι M k
    q := q
    Z := range e
    om := fun g ↦ κ '' omg g
    sec := fun g o ↦ e '' sct g o
    IA := κ '' (π '' lab s)
    IB := κ '' (π '' lab s')
    continuous_q := hq
    surjective_q := Quotient.mk_surjective
    isClosed_Z := hZ
    dense_Z := fun O hO hne ↦ ?_
    injOn_q := hinj
    isClosed_om := fun g ↦ hκ.isClosedMap _ (isClosed_omg g)
    cut_om := fun g ↦ Splits.cut_image hκ (cut_omg g)
    disjoint_om := fun g g' h ↦ (disjoint_image_iff hκi).2 (disjoint_omg h)
    exists_sec := ?_
    unique_sec := ?_
    near := fun p O hO hp D hD ↦ ?_
    isClosed_IA := hlab s
    isClosed_IB := hlab s'
    disjoint_I := (disjoint_image_iff hκi).2 (disjoint_lab hss)
    force := fun W W' hW hW' hWW hd h1 h2 ↦ ?_ }⟩
  · by_contra! h
    obtain ⟨x, hx⟩ := hne
    obtain ⟨a, b, hab, h3, h4⟩ := exists_Icc_mem_subset_of_mem_nhds (hO.mem_nhds hx)
    have h5 : IsPreconnected (e ⁻¹' Icc a b) := by
      rw [← (hc.isClosedEmbedding he).isInducing.isPreconnected_image,
        image_preimage_eq_of_subset fun y hy ↦ h y (h4 hy)]
      exact isPreconnected_Icc
    have h6 : (Icc a b).Subsingleton := by
      rw [← image_preimage_eq_of_subset (f := e) fun y hy ↦ h y (h4 hy)]
      exact h5.subsingleton.image e
    have h8 : ({x} : Set I) ∈ 𝓝 x := Filter.mem_of_superset h3 fun y hy ↦ h6 hy hab
    refine Filter.NeBot.ne (inferInstance : (𝓝[≠] x).NeBot) (Filter.empty_mem_iff_bot.1 ?_)
    exact mem_nhdsWithin_iff_exists_mem_nhds_inter.2 ⟨{x}, h8, fun y hy ↦ hy.2 hy.1⟩
  · rintro g _ ⟨p, hp, rfl⟩ o
    obtain ⟨x, hx, rfl⟩ := hp
    obtain ⟨y, hy⟩ := pt_exists_rel hx o
    refine ⟨e y, ⟨y, rfl⟩, ⟨y, pt_subset_sct hy.right, rfl⟩, ?_⟩
    exact (hκe y).symm.trans (congrArg κ (toCrv_eq.2 (.inr ⟨_, _, _, hy⟩)).symm)
  · rintro g o o' _ ⟨x, hx, rfl⟩ ⟨y, hy, h⟩
    obtain rfl := he h
    exact sct_unique hx hy
  · have key : ∃ (U : Set (Lim ι M k)) (Φ : Finset (Org ι M k)) (l : Org ι M k → ι), IsClopen U ∧
        (∀ z, q (e z) = p → z ∈ U) ∧ (∀ z ∈ U, q (e z) ∈ O) ∧ ∀ z ∈ U, ∀ z' ∉ U, π z = π z' →
          ∃ g ∈ Φ, π z ∈ omg g ∧ z ∈ sct g (some (l g)) := by
      by_cases hpκ : p ∈ range κ
      · obtain ⟨x, rfl⟩ := hpκ
        obtain ⟨U, Φ, l, h1, h2, h3, h4⟩ := exists_near x (hO.preimage hκ.continuous) hp
        refine ⟨U, Φ, l, h1, fun z hz ↦ h2 (hκi ((hκe z).trans hz)), fun z hz ↦ ?_, h4⟩
        rw [← hκe]
        exact h3 hz
      · exact ⟨∅, ∅, fun _ ↦ Classical.arbitrary ι, isClopen_empty,
          fun z hz ↦ (hpκ ⟨π z, (hκe z).trans hz⟩).elim, fun z hz ↦ hz.elim, fun z hz ↦ hz.elim⟩
    obtain ⟨U, Φ, l, h1, h2, h3, h4⟩ := key
    have hec {V : Set (Lim ι M k)} (hV : IsClosed V) : IsClosed (e '' V) :=
      (hc.isClosedEmbedding he).isClosedMap _ hV
    obtain ⟨P, Q, hP, hQ, hPQ, h5, h6, h7, h8⟩ := Grid.exists_grid
      (K := e '' U ∪ q ⁻¹' {p}) (K' := e '' Uᶜ ∪ (q ⁻¹' O)ᶜ)
      ((hec h1.1).union (isClosed_singleton.preimage hq))
      ((hec h1.compl.1).union (hO.preimage hq).isClosed_compl) (by
        refine disjoint_left.2 ?_
        rintro x (⟨z, hz, rfl⟩ | hx) (⟨z', hz', h9⟩ | hx')
        · exact hz' (he h9 ▸ hz)
        · exact hx' (h3 z hz)
        · subst h9
          exact hz' (h2 z' hx)
        · exact hx' (show q x ∈ O from (show q x = p from hx) ▸ hp)) hD
    refine ⟨P, Q, Φ, l, hP, hQ, hPQ, fun x hx h ↦ h6.le_bot ⟨hx, .inr h⟩, fun x hx ↦ ?_, h7,
      disjoint_union_right.2 ⟨disjoint_left.2 ?_, h8⟩, ?_⟩
    · by_contra h
      exact h5.le_bot ⟨hx, .inr h⟩
    · rintro _ hx ⟨z, rfl⟩
      by_cases hz : z ∈ U
      · exact h6.le_bot ⟨hx.2, .inl ⟨z, hz, rfl⟩⟩
      · exact h5.le_bot ⟨hx.1, .inl ⟨z, hz, rfl⟩⟩
    · rintro _ ⟨⟨z, rfl⟩, hz⟩ _ ⟨⟨z', rfl⟩, hz'⟩ h
      have hzU : z ∈ U := by
        by_contra h9
        exact h5.le_bot ⟨hz, .inl ⟨z, h9, rfl⟩⟩
      have hzU' : z' ∉ U := fun h9 ↦ h6.le_bot ⟨hz', .inl ⟨z', h9, rfl⟩⟩
      obtain ⟨g, hg, h9, h10⟩ := h4 z hzU z' hzU' (hqz.1 h)
      exact ⟨g, hg, ⟨π z, h9, hκe z⟩, z, h10, rfl⟩
  · have hWc : (e ⁻¹' W)ᶜ = e ⁻¹' W' := by
      ext z
      exact ⟨fun h ↦ (hWW ⟨z, rfl⟩).resolve_left h, fun h h' ↦ hd.le_bot ⟨⟨⟨z, rfl⟩, h'⟩, h⟩⟩
    have hWo : IsClopen (e ⁻¹' W) := ⟨hW.preimage hc, by
      rw [← isClosed_compl_iff, hWc]
      exact hW'.preimage hc⟩
    obtain ⟨g, z, hz, h⟩ := exists_bad_thread le_rfl hs hs' hWo
      (fun z hz ↦ h1 _ ⟨z, rfl⟩ (hlabm hz)) (disjoint_left.2 fun z hz hz' ↦
        (hWc.ge (h2 _ ⟨z, rfl⟩ (hlabm hz'))) hz)
    have hzg : π z ∈ omg g := mem_omg.2 ⟨_, hz⟩
    have h0 : ∀ y ∈ sct g none, π y = π z → y = z := fun y hy h10 ↦
      eq_of_sct h10 (show toCrv y ∈ omg g from
      (show toCrv y = toCrv z from h10) ▸ hzg) hy (pt_subset_sct hz)
    have hj : ∀ c, ∀ y ∈ sct g (some c), π y = π z → ¬(e z ∈ W ↔ e y ∈ W) := by
      intro c y hy h10
      obtain ⟨y', hy'⟩ := pt_exists_rel hz (some c)
      have h11 : y = y' := eq_of_sct (h10.trans (toCrv_eq.2 (.inr ⟨_, _, _, hy'⟩)))
        (show toCrv y ∈ omg g from (show toCrv y = toCrv z from h10) ▸ hzg) hy
        (pt_subset_sct hy'.right)
      exact h11 ▸ h c y' hy'
    refine ⟨g, q (e z), ⟨π z, hzg, hκe z⟩, ?_⟩
    by_cases hzW : e z ∈ W
    · refine .inl ⟨?_, fun c ↦ ?_⟩
      · rintro _ - ⟨y, hy, rfl⟩ h10
        exact h0 y hy (hqz.1 h10) ▸ hzW
      · rintro _ - ⟨y, hy, rfl⟩ h10
        exact hWc.le fun h11 ↦ hj c y hy (hqz.1 h10) ⟨fun _ ↦ h11, fun _ ↦ hzW⟩
    · refine .inr ⟨?_, fun c ↦ ?_⟩
      · rintro _ - ⟨y, hy, rfl⟩ h10
        exact h0 y hy (hqz.1 h10) ▸ hWc.le hzW
      · rintro _ - ⟨y, hy, rfl⟩ h10
        by_contra h11
        exact hj c y hy (hqz.1 h10) ⟨fun h ↦ (hzW h).elim, fun h ↦ (h11 h).elim⟩

end Pinch

end TopologyByExample.OpenProblems.Resolved
