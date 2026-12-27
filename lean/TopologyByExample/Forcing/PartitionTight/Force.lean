/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.PartitionTight.Quotient
public import TopologyByExample.Forcing.PartitionTight.Reading
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Master conditions which force that trees meet a line

For a single forcing we express by means of tables that a condition is generic over a submodel, that
it forces all positive trees in the extension of the submodel to meet a line, and that it forces
this for the tree of a given table. The one-step preservation property gives such conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable ProperIteration PartitionForcing

/-- The condition `u` forces that the tree of the table `D` meets the line above `w`. The sets `A`,
`L`, `O`, `Λ` and `o` stand for the conditions, the order, the relation of lying on the line, the
comparison of lengths and the set of nodes. -/
def ForceMeet (A L O Λ o D w u : ZFSet.{u}) : Prop :=
  ∀ x ∈ o, ∀ v ∈ A, ZFSet.pair v u ∈ L → ∃ u' ∈ A, ZFSet.pair u' v ∈ L ∧ ∃ r ∈ A,
    ZFSet.pair u' r ∈ L ∧ ∃ w' ∈ o, ZFSet.pair r w' ∈ D ∧ ZFSet.pair w w' ∈ O ∧
      ZFSet.pair x w' ∈ Λ

variable {V : CTM.{u}} {Q : ForcingPoset V.carrier} {G : Set ZFSet.{u}} {ℓ : Line.{u}} {w w₀ : Node}
  {θ N C Ω B X D T u v y t : ZFSet.{u}}

/-- A condition forces that a tree meets the line if this holds in all extensions. -/
theorem forceMeet_of_forall (hu : u ∈ Q.P)
    (h : ∀ G, IsGeneric Q G → u ∈ G → Meets C ℓ (genTree G D) w) :
    ForceMeet Q.P Q.le (lineRel C ℓ) longRel ZFSet.omega D (nd w) u := by
  refine forall_node.mpr fun x v _ hvu ↦ ?_
  have hvu : Q.Le v u := hvu
  obtain ⟨G, hG, hvG⟩ := exists_generic V Q hvu.mem_left
  obtain ⟨w', ⟨r, hr, h1⟩, h2, h3, h4⟩ := h G hG (hG.upward hvG hu hvu) x.length
  obtain ⟨u', hu', h5, h6⟩ := hG.directed hvG hr
  exact ⟨u', hG.subset hu', h5, r, hG.subset hr, h6, _, nd_mem_omega w', h1,
    mem_nodeRel.mpr ⟨h2, h4⟩, mem_nodeRel.mpr h3⟩

private theorem definable_step (Q : ForcingPoset V.carrier) (hO : lineRel C ℓ ∈ V.carrier)
    (hD : D ∈ V.carrier) (w x : Node) :
    Definable1 V.carrier (fun u' ↦ ∃ r ∈ Q.P, Q.Le u' r ∧ ∃ w' ∈ ZFSet.omega.{u},
      ZFSet.pair r w' ∈ D ∧ ZFSet.pair (nd w) w' ∈ lineRel C ℓ ∧
        ZFSet.pair (nd x) w' ∈ longRel) := by
  have h1 : nd w ∈ V.carrier := zfNat_mem _
  have h2 : nd x ∈ V.carrier := zfNat_mem _
  have h3 : longRel ∈ V.carrier := longRel_mem
  have hP := Q.P_mem
  have hL := definable_le Q
  zfdef [hL]

/-- If a condition in the generic set forces that the tree meets the line, then this holds. -/
theorem ForceMeet.meets (h : ForceMeet Q.P Q.le (lineRel C ℓ) longRel ZFSet.omega D (nd w) u)
    (hO : lineRel C ℓ ∈ V.carrier) (hD : D ∈ V.carrier) (hG : IsGeneric Q G) (hu : u ∈ G) :
    Meets C ℓ (genTree G D) w := by
  intro l
  obtain ⟨u', hu', ⟨r, hr, h1, w', hw', h2, h3, h4⟩, -⟩ := hG.meets_definable_denseBelow hu
    (definable_step Q hO hD w (List.replicate l 0)) fun v hv hvu ↦ by
      obtain ⟨u', h1, h2, h3⟩ := h _ (nd_mem_omega (List.replicate l 0)) v hv hvu
      exact ⟨u', h1, h2, h3⟩
  obtain ⟨w', rfl⟩ := exists_node.mp ⟨w', hw', rfl⟩
  obtain ⟨h5, h6⟩ := mem_nodeRel.mp h3
  exact ⟨w', ⟨r, hG.upward hu' hr h1, h2⟩, h5, by simpa using mem_nodeRel.mp h4, h6⟩

/-- If the tree meets the line, then this is forced by a condition in the generic set. -/
theorem exists_forceMeet (hO : lineRel C ℓ ∈ V.carrier) (hD : D ∈ V.carrier) (hG : IsGeneric Q G)
    (h : Meets C ℓ (genTree G D) w) (hv : v ∈ G) : ∃ u ∈ G, Q.Le u v ∧
      ForceMeet Q.P Q.le (lineRel C ℓ) longRel ZFSet.omega D (nd w) u := by
  let W (x u' : ZFSet.{u}) := ∃ r ∈ Q.P, Q.Le u' r ∧ ∃ w' ∈ ZFSet.omega.{u},
    ZFSet.pair r w' ∈ D ∧ ZFSet.pair (nd w) w' ∈ lineRel C ℓ ∧ ZFSet.pair x w' ∈ longRel
  have h1 : nd w ∈ V.carrier := zfNat_mem _
  have h3 : longRel ∈ V.carrier := longRel_mem
  have hP := Q.P_mem
  have hL := definable_le Q
  have hW : Definable2 V.carrier W := by zfdef [hL]
  obtain ⟨u, hu, hQ, huv⟩ := hG.meets_definable_denseBelow hv
    (Q := fun u ↦ (∀ x ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, Q.Le v u → ∃ u' ∈ Q.P, Q.Le u' v ∧ W x u') ∨
      ∃ x ∈ ZFSet.omega.{u}, ∀ u' ∈ Q.P, Q.Le u' u → ¬ W x u') (by zfdef [hL, hW]) fun u hu _ ↦ by
      by_cases h : ∀ x ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, Q.Le v u → ∃ u' ∈ Q.P, Q.Le u' v ∧ W x u'
      · exact ⟨u, hu, Q.le_refl u hu, .inl h⟩
      · push Not at h
        obtain ⟨x, hx, v', hv', h1, h2⟩ := h
        exact ⟨v', hv', h1, .inr ⟨x, hx, fun u' hu' hle ↦ h2 u' hu' hle⟩⟩
  refine ⟨u, hu, huv, ?_⟩
  rcases hQ with hQ | ⟨x, hx, hno⟩
  · exact hQ
  · obtain ⟨x, rfl⟩ := exists_node.mp ⟨x, hx, rfl⟩
    obtain ⟨w', ⟨r, hr, h1⟩, h2, h3, h4⟩ := h x.length
    obtain ⟨u', hu', h5, h6⟩ := hG.directed hu hr
    exact (hno u' (hG.subset hu') h5 ⟨r, hG.subset hr, h6, _, nd_mem_omega w', h1,
      mem_nodeRel.mpr ⟨h2, h4⟩, mem_nodeRel.mpr h3⟩).elim

/-! ### Full tables -/

/-- The formula for tables which are positive below all conditions. The parameters `s`, `E`, `Z` and
`o` stand for the set of good extensions, the extensions by one label, the requirements and the set
of nodes, and `e` for the empty node. -/
def FullF (A L s E Z o e D : ZFSet.{u}) : Prop :=
  (∀ r ∈ A, ∀ r' ∈ A, ∀ w ∈ o, ZFSet.pair r' r ∈ L → ZFSet.pair r w ∈ D → ZFSet.pair r' w ∈ D) ∧
  (∀ r ∈ A, ∀ w ∈ o, ∀ u ∈ o, ZFSet.pair w u ∈ E → ZFSet.pair r u ∈ D → ZFSet.pair r w ∈ D) ∧
  (∀ r ∈ A, ∀ w ∈ o, ZFSet.pair r w ∈ D → ∀ z ∈ Z, ∃ r' ∈ A, ZFSet.pair r' r ∈ L ∧ ∃ u ∈ o,
    ZFSet.pair z (ZFSet.pair w u) ∈ s ∧ ZFSet.pair r' u ∈ D) ∧
  ∀ r ∈ A, ∃ r' ∈ A, ZFSet.pair r' r ∈ L ∧ ZFSet.pair r' e ∈ D

/-- The formula describes full tables. -/
theorem fullF_iff : FullF Q.P Q.le (stepSet C Ω) oneStep (ZFSet.prod Ω ZFSet.omega) ZFSet.omega
    (nd []) D ↔ FullTable Q C Ω D := by
  have hone {r : ZFSet.{u}} (hr : r ∈ Q.P) : ZFSet.pair r Q.one ∈ Q.le := Q.le_one r hr
  simp only [FullF, oneStep, forall_node, exists_node, mem_nodeRel]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨⟨fun r hr r' hr' w _ hle h ↦ h1 r hr r' hr' w hle h,
      fun r hr w x _ _ h ↦ h2 r hr w _ ⟨x, rfl⟩ h, fun r hr w _ _ h b hb m ↦ ?_⟩, fun r hr ↦ ?_⟩
    · obtain ⟨r', hr', hle, u, hu, h'⟩ := h3 r hr w h _
        (ZFSet.pair_mem_prod.mpr ⟨hb, zfNat_mem_omega m⟩)
      obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp hu
      exact ⟨r', hr', hle, x, hx, h'⟩
    · obtain ⟨r', -, h⟩ := h4 r hr
      exact ⟨r', h⟩
  · rintro ⟨⟨h1, h2, h3⟩, h4⟩
    refine ⟨fun r hr r' hr' w hle h ↦ h1 r hr r' hr' w (hone hr) hle h, ?_, ?_, fun r hr ↦ ?_⟩
    · rintro r hr w _ ⟨x, rfl⟩ h
      exact h2 r hr w x (hone hr) List.nil_prefix h
    · intro r hr w h z hz
      obtain ⟨b, hb, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨r', hr', hle, x, hx, h'⟩ := h3 r hr w (hone hr) List.nil_prefix h b hb m
      exact ⟨r', hr', hle, _, mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, h'⟩
    · obtain ⟨r', h, h'⟩ := h4 r hr
      exact ⟨r', h.mem_left, h, h'⟩

private theorem fst_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V.carrier) : a ∈ V.carrier := by
  have h1 : ({a} : ZFSet.{u}) ∈ V.carrier :=
    TransitiveModel.trans h (ZFSet.mem_pair.mpr (.inl rfl))
  exact TransitiveModel.trans h1 (ZFSet.mem_singleton.mpr rfl)

/-- The tree of a full table is positive. -/
theorem FullTable.positive (hD : FullTable Q C Ω D) (hs : stepSet C Ω ∈ V.carrier)
    (hDV : D ∈ V.carrier) (hG : IsGeneric Q G) : Positive C Ω (genTree G D) [] := by
  have hP := Q.P_mem
  have hone {r : ZFSet.{u}} (hr : r ∈ Q.P) : ZFSet.pair r Q.one ∈ Q.le := Q.le_one r hr
  have h0 : nd [] ∈ V.carrier := zfNat_mem _
  refine ⟨?_, fun w x _ ⟨r, hr, h⟩ ↦ ⟨r, hr, hD.table.closed r (hG.subset hr) w x
    (hone (hG.subset hr)) List.nil_prefix h⟩, fun w ⟨r, hr, h⟩ _ b hb m ↦ ?_⟩
  · obtain ⟨r, hr, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun r ↦ ZFSet.pair r (nd []) ∈ D) (by zfdef) fun r hr _ ↦ by
        obtain ⟨r', h1, h2⟩ := hD.root r hr
        exact ⟨r', h1.mem_left, h1, h2⟩
    exact ⟨r, hr, h⟩
  · have hz : ZFSet.pair b (zfNat m) ∈ V.carrier := by
      obtain ⟨x, hx⟩ := exists_good C b m
      have h1 : ZFSet.pair (ZFSet.pair b (zfNat m)) (ZFSet.pair (nd w) (nd (w ++ [x]))) ∈
          stepSet C Ω := mem_stepSet.mpr ⟨hb, x, hx, rfl⟩
      exact fst_mem (TransitiveModel.trans hs h1)
    have hw : nd w ∈ V.carrier := zfNat_mem _
    obtain ⟨r', hr', ⟨u, hu, h1, h2⟩, -⟩ := hG.meets_definable_denseBelow hr
      (Q := fun r ↦ ∃ u ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair b (zfNat m))
        (ZFSet.pair (nd w) u) ∈ stepSet C Ω ∧ ZFSet.pair r u ∈ D) (by zfdef) fun r₁ hr₁ hle ↦ by
        have hr := hG.subset hr
        obtain ⟨r₂, hr₂, h1, x, hx, h2⟩ := hD.table.ext r₁ hr₁ w (hone hr₁) List.nil_prefix
          (hD.table.down r hr r₁ hr₁ w (hone hr) hle h) b hb m
        exact ⟨r₂, hr₂, h1, _, nd_mem_omega _, mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, h2⟩
    obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
    obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp h1
    exact ⟨x, hx, r', hr', h2⟩

/-! ### Good conditions -/

/-- The formula for the requirements on a condition `y`: it is generic over `N`, extends `t` if `t`
is a condition, and forces that all trees given by full tables in `N` meet the line and that the
tree of `T` meets the line above `w` if it meets the line in the model. -/
def GoodF (y A L N t O Λ o T w s E Z e : ZFSet.{u}) : Prop :=
  (y ∈ A ∧ ∀ D ∈ N, (D ⊆ A ∧ ∀ u ∈ A, ∃ d ∈ D, ZFSet.pair d u ∈ L) → ∀ v ∈ A,
    ZFSet.pair v y ∈ L → ∃ a ∈ D, a ∈ N ∧ ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L) ∧
  (t ∈ A → ZFSet.pair y t ∈ L) ∧
  (∀ D ∈ N, FullF A L s E Z o e D → ∀ v ∈ A, ZFSet.pair v y ∈ L → ∃ u ∈ A, ZFSet.pair u v ∈ L ∧
    ∃ w ∈ o, ForceMeet A L O Λ o D w u) ∧
  ((∀ x ∈ o, ∃ r ∈ A, ∃ w' ∈ o, ZFSet.pair r w' ∈ T ∧ ZFSet.pair w w' ∈ O ∧
    ZFSet.pair x w' ∈ Λ) → ForceMeet A L O Λ o T w y)

/-- The requirements on a condition. -/
abbrev GoodAt (Q : ForcingPoset V.carrier) (C Ω N : ZFSet.{u}) (ℓ : Line.{u}) (t T : ZFSet.{u})
    (w₀ : Node) (y : ZFSet.{u}) : Prop :=
  GoodF y Q.P Q.le N t (lineRel C ℓ) longRel ZFSet.omega T (nd w₀) (stepSet C Ω) oneStep
    (ZFSet.prod Ω ZFSet.omega) (nd [])

/-- The set of all nodes meets the line above some node. -/
theorem exists_meets_univ {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) (hF : Fast C Ω ℓ 𝒩) :
    ∃ w, Meets C ℓ Set.univ w := by
  obtain ⟨w, -, h⟩ := hF Set.univ
    (ar_iff.mp ((show Ar _ (fun w : Node ↦ w = w) by arith h𝒩).of_iff fun _ ↦ by simp))
    ⟨trivial, fun _ _ _ _ ↦ trivial, fun _ _ _ b _ m ↦ by
      obtain ⟨x, hx⟩ := exists_good C b m
      exact ⟨x, hx, trivial⟩⟩
  exact ⟨w, h⟩

/-- The tree given by a table in the submodel belongs to the extension of the submodel. -/
theorem genTree_mem_reals (hprop : IsProperIn V.carrier Q) (A : ArithModel V.carrier θ N)
    (hpow : powersetIn V.carrier Q.P ∈ heredCardLtIn V.carrier θ) (hP : Q.P ∈ N) (hL : Q.le ∈ N)
    (hD : D ∈ N) (hy : IsNGenericIn V.carrier Q N y) (hG : IsGeneric Q G) (hyG : y ∈ G) :
    encode '' genTree G D ∈ reals (genericSubmodel Q N G) := by
  have hm := A.model
  have hne := A.nonempty
  have h1 : ZFSet.sep (fun p ↦ ∀ r ∈ Q.P, ZFSet.pair r p ∈ Q.le) Q.P ∈ N :=
    sep_mem_model hm hP (by bdef hne)
  obtain ⟨o, ho, h2⟩ := hm.pick h1 ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_one⟩⟩
  obtain ⟨hoP, h2⟩ := ZFSet.mem_sep.mp h2
  have hoG : o ∈ G := hG.upward hG.one_mem hoP (h2 _ Q.one_mem_P)
  have hsub {x : ZFSet.{u}} (hx : x ∈ N) : x ∈ genericSubmodel Q N G :=
    (mem_genericSubmodel_iff _ hG.one_mem).mpr
      ⟨_, hm.check_mem ho hx, isName_check hoP x, val_check hoG x⟩
  have hA : ArithModel (V.extend Q hG).carrier θ (genericSubmodel Q N G) :=
    ⟨NoNewReals.model_extend hG (proper_preserves_aleph1 V Q hprop hG) hm hP hL hpow hy hyG,
      hsub A.prim⟩
  have hset : genericSet Q G ∈ genericSubmodel Q N G := by
    refine (mem_genericSubmodel_iff _ hG.one_mem).mpr
      ⟨_, NoNewReals.gDot_mem_model hm ho hP, isName_gDot hoP, ?_⟩
    ext x
    rw [mem_val, mem_genericSet hG.subset]
    constructor
    · rintro ⟨σ, r, h, hr, rfl⟩
      obtain ⟨r', -, he⟩ := mem_gDot.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [val_check hoG]
    · exact fun hx ↦ ⟨_, x, mem_gDot.mpr ⟨x, hG.subset hx, rfl⟩, hx, val_check hoG x⟩
  have hD' := hsub hD
  have hne' := hA.nonempty
  refine ar_iff.mp (hA.ar (R := fun x ↦ ∃ r ∈ genericSet Q G, ZFSet.pair r x ∈ D) (by bdef hne')
    fun w ↦ ?_)
  simp only [mem_genericSet hG.subset]
  exact Iff.rfl

/-- **Good conditions exist** for forcings with the one-step preservation property. -/
theorem PreservesLines.exists_good (hQ : PreservesLines V.carrier Q C Ω B X)
    (hprop : IsProperIn V.carrier Q) (A : ArithModel V.carrier θ N)
    (hpow : powersetIn V.carrier Q.P ∈ heredCardLtIn V.carrier θ) (hP : Q.P ∈ N) (hL : Q.le ∈ N)
    (hC : C ∈ N) (hΩ : Ω ∈ N) (hB : B ∈ N) (hX : X ∈ N) (hℓ : IsLine V.carrier C Ω B N ℓ)
    (hF : Fast C Ω ℓ (reals N)) (ht : t ∈ Q.P → t ∈ N) (hT : T ∈ N)
    (hpos : ∀ s ∈ Q.P, PosTable C Ω Q.P Q.le T s w₀)
    (hle : ∀ r w, ZFSet.pair r (nd w) ∈ T → t ∈ Q.P → Q.Le r t) :
    ∃ y, GoodAt Q C Ω N ℓ t T w₀ y := by
  have hm := A.model
  have hne := A.nonempty
  have hO : lineRel C ℓ ∈ V.carrier := lineRel_mem hℓ.arith
  obtain ⟨p, hpN, hp, hpt, hpT⟩ : ∃ p ∈ N, p ∈ Q.P ∧ (t ∈ Q.P → p = t) ∧
      ∀ r w, r ∈ Q.P → ZFSet.pair r (nd w) ∈ T → Q.Le r p := by
    by_cases h : t ∈ Q.P
    · exact ⟨t, ht h, h, fun _ ↦ rfl, fun r w _ h' ↦ hle r w h' h⟩
    · have h1 : ZFSet.sep (fun p ↦ ∀ r ∈ Q.P, ZFSet.pair r p ∈ Q.le) Q.P ∈ N :=
        sep_mem_model hm hP (by bdef hne)
      obtain ⟨p, hpN, hp⟩ := hm.pick h1 ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_one⟩⟩
      obtain ⟨hp, h2⟩ := ZFSet.mem_sep.mp hp
      exact ⟨p, hpN, hp, fun h' ↦ (h h').elim, fun r _ hr _ ↦ h2 r hr⟩
  -- If the tree does not meet the line, then we use the table of all pairs instead.
  obtain ⟨U, hU, w₁, hUpos, hUmeet, hUT⟩ : ∃ U ∈ N, ∃ w₁, PosTable C Ω Q.P Q.le U p w₁ ∧
      Meets C ℓ (treeAt Q.P Q.le U p) w₁ ∧
        (Meets C ℓ (treeAt Q.P Q.le T p) w₀ → U = T ∧ w₁ = w₀) := by
    by_cases h : Meets C ℓ (treeAt Q.P Q.le T p) w₀
    · exact ⟨T, hT, w₀, hpos p hp, h, fun _ ↦ ⟨rfl, rfl⟩⟩
    · obtain ⟨w₁, h1⟩ := exists_meets_univ A.arithClosed hF
      refine ⟨ZFSet.prod Q.P ZFSet.omega, prod_mem_submodel hm hP A.omega, w₁,
        posTable_full Q.le_refl fun _ h ↦ h, fun l ↦ ?_, fun h' ↦ (h h').elim⟩
      obtain ⟨w, -, h2⟩ := h1 l
      exact ⟨w, ⟨p, hp, Q.le_refl p hp, ZFSet.pair_mem_prod.mpr ⟨hp, nd_mem_omega w⟩⟩, h2⟩
  obtain ⟨y, hyp, hgen, hy⟩ := hQ θ N ℓ A hpow hP hL hC hΩ hB hX hℓ hF p hpN hp U hU w₁ hUpos hUmeet
  refine ⟨y, ⟨hgen.1, fun D hD h v _ hv ↦ ?_⟩, fun h ↦ hpt h ▸ hyp, fun D hD hfull v hv hvy ↦ ?_,
    fun h ↦ ?_⟩
  · obtain ⟨a, ha, hw⟩ := hgen.2 D hD h.1 h.2 v hv
    exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hw⟩
  · have hfull := fullF_iff.mp hfull
    obtain ⟨G, hG, hvG⟩ := exists_generic V Q hv
    have hyG := hG.upward hvG hgen.1 hvy
    have hDV := hm.trans hD
    obtain ⟨w, -, h1⟩ := (hy G hG hyG).1 _
      (genTree_mem_reals hprop A hpow hP hL hD hgen hG hyG)
      (hfull.positive (hm.trans (A.stepSet_mem hC hΩ)) hDV hG)
    obtain ⟨u, hu, huv, h2⟩ := exists_forceMeet hO hDV hG h1 hvG
    exact ⟨u, hG.subset hu, huv, _, nd_mem_omega w, h2⟩
  · have h' : Meets C ℓ (treeAt Q.P Q.le T p) w₀ := fun l ↦ by
      obtain ⟨r, hr, w', hw', h1, h2, h3⟩ := h _ (nd_mem_omega (List.replicate l 0))
      obtain ⟨w', rfl⟩ := exists_node.mp ⟨w', hw', rfl⟩
      obtain ⟨h4, h5⟩ := mem_nodeRel.mp h2
      exact ⟨w', ⟨r, hr, hpT r w' hr h1, h1⟩, h4, by simpa using mem_nodeRel.mp h3, h5⟩
    obtain ⟨rfl, rfl⟩ := hUT h'
    exact forceMeet_of_forall hgen.1 fun G hG hyG ↦ (hy G hG hyG).2

end TopologyByExample.Forcing.PartitionTight
