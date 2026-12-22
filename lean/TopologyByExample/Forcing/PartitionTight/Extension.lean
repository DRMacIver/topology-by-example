/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Submodel
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.PPoint.LimitMasterMap
import TopologyByExample.Forcing.Iteration.Mix
import TopologyByExample.Forcing.PPoint.LimitMixture
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Extending master conditions which keep a line

We state the extension property of master conditions for a line which is met by all positive trees
in the generic extensions of a submodel. The new condition also forces that the tree of a single
table goes on to meet the line, if it does so at the earlier stage. We apply the property to the
restrictions of tables.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's
AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable ProperIteration PartitionForcing

variable {M : CTM.{u}} {κ β k l p q r s u v a x T C Ω B X : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ} {θ N : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {ℓ : Line.{u}} {w w₀ : Node}

/-- The conditional extension property at stage `α` for lines which are met by all positive trees in
the generic extension of a submodel. The submodels contain the parameters `B` and `X`. -/
def ExtendsAt (S : CSIterSpec M κ) (C Ω B X : ZFSet.{u}) {α : ZFSet.{u}} (hα : α ∈ insert κ κ) :
    Prop :=
  ∀ {θ N : ZFSet.{u}} {ℓ : Line.{u}} {k q p T : ZFSet.{u}} {w₀ : Node} (hk : k ∈ insert κ κ),
    Ctx S hα C Ω θ N → B ∈ N → X ∈ N → IsLine M.carrier C Ω B N ℓ → k ⊆ α → k ∈ N →
    IsNGenericIn M.carrier (P S hk) N q →
    (∀ K, IsGeneric (P S hk) K → q ∈ K → Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K))) →
    p ∈ N → p ∈ (P S hα).P → T ∈ N → PosTable C Ω (P S hα).P (P S hα).le T p w₀ →
    ∃ r, Master (P S hα) N k q p r ∧ ∀ G, IsGeneric (P S hα) G → r ∈ G →
      Fast C Ω ℓ (reals (genericSubmodel (P S hα) N G)) ∧
      (p ∈ G → Meets C ℓ (treeAt (quot S hα k G) (P S hα).le T p) w₀ →
        Meets C ℓ (treeAt (quot S hα α G) (P S hα).le T p) w₀)

/-- The conditions with generic restriction are determined by the restricted generic set. -/
theorem quot_restrict (hk : k ∈ insert κ κ) :
    quot S hβ k {p | p ∈ (P S hk).P ∧ p ∈ G} = quot S hβ k G := by
  ext r
  rw [mem_quot, mem_quot]
  exact and_congr_right fun hr ↦ and_iff_right (res_mem hk hr)

/-! ### Restrictions of tables -/

/-- The table at stage `l` whose tree is the tree of `T` below `s`. -/
def proj (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (hl : l ∈ insert κ κ) (T s : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ u ∈ (P S hl).P, ∃ w ∈ ZFSet.omega.{u}, z = ZFSet.pair u w ∧
    ∃ r ∈ (P S hβ).P, ZFSet.pair r s ∈ (P S hβ).le ∧ ZFSet.pair r w ∈ T ∧ ∃ u' ∈ (P S hl).P,
      ZFSet.pair r u' ∈ ZFSet.pairSep (fun r u ↦ u = restrict r l) (P S hβ).P (P S hl).P ∧
        ZFSet.pair u u' ∈ (P S hl).le) (ZFSet.prod (P S hl).P ZFSet.omega)

/-- The pairs in the restricted table. -/
theorem mem_proj : ZFSet.pair u (nd w) ∈ proj S hβ hl T s ↔ ∃ r, (P S hβ).Le r s ∧
    ZFSet.pair r (nd w) ∈ T ∧ (P S hl).Le u (restrict r l) := by
  rw [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, u₁, -, w₁, -, he, r, -, h1, h2, u', -, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨r₂, -, u₂, -, he, rfl⟩ := ZFSet.mem_pairSep.mp h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨r, h1, h2, h4⟩
  · rintro ⟨r, h1, h2, h3⟩
    exact ⟨⟨h3.mem_left, nd_mem_omega w⟩, u, h3.mem_left, _, nd_mem_omega w, rfl, r, h1.mem_left,
      h1, h2, _, h3.mem_right, ZFSet.mem_pairSep.mpr ⟨r, h1.mem_left, _, h3.mem_right, rfl, rfl⟩,
      h3⟩

/-- The restricted table is positive. -/
theorem posTable_proj (hlb : l ⊆ β)
    (hT : PosTable C Ω (P S hβ).P (P S hβ).le T s w₀) :
    PosTable C Ω (P S hl).P (P S hl).le (proj S hβ hl T s) (restrict s l) w₀ := by
  refine ⟨fun u _ u' _ w _ hle h ↦ ?_, fun u _ w x _ hw h ↦ ?_, fun u _ w _ hw h b hb m ↦ ?_⟩
  · obtain ⟨r, h1, h2, h3⟩ := mem_proj.mp h
    exact mem_proj.mpr ⟨r, h1, h2, ForcingPoset.Le.trans (poset := P S hl) hle h3⟩
  · obtain ⟨r, h1, h2, h3⟩ := mem_proj.mp h
    exact mem_proj.mpr ⟨r, h1, hT.closed r h1.mem_left w x h1 hw h2, h3⟩
  · obtain ⟨r, h1, h2, h3⟩ := mem_proj.mp h
    obtain ⟨h4, h5, h6, -⟩ := csIterConcat_props S hl hβ hlb h3.mem_left h1.mem_left h3
    have h7 := h6.trans h1
    obtain ⟨r', hr', hle, x, hx, h8⟩ := hT.ext _ h4 w h7 hw
      (hT.down r h1.mem_left _ h4 w h1 h6 h2) b hb m
    have h9 := csIter_le_restrict S hl hβ hle
    rw [h5] at h9
    exact ⟨_, h9.mem_left, h9, x, hx, mem_proj.mpr ⟨r', ForcingPoset.Le.trans
      (poset := P S hβ) hle h7, h8, (P S hl).le_refl _ h9.mem_left⟩⟩

/-- The restricted table has the same tree at stages up to `l`. -/
theorem treeAt_proj (hkl : k ⊆ l) (hk : k ∈ insert κ κ) (hG : IsGeneric (P S hl) G) :
    treeAt (quot S hl k G) (P S hl).le (proj S hβ hl T s) (restrict s l) =
      treeAt (quot S hβ k G) (P S hβ).le T s := by
  ext w
  constructor
  · rintro ⟨u, hu, -, h⟩
    obtain ⟨r, h1, h2, h3⟩ := mem_proj.mp h
    have h4 := csIter_le_restrict S hk hl h3
    rw [restrict_restrict_of_subset hkl] at h4
    have h5 := lift_le hl hkl h4
    exact ⟨r, mem_quot.mpr ⟨h1.mem_left, hG.upward (mem_quot.mp hu).2 h5.mem_right h5⟩, h1, h2⟩
  · rintro ⟨r, hr, h1, h2⟩
    obtain ⟨hr, hrG⟩ := mem_quot.mp hr
    have h3 := res_mem hl hr
    exact ⟨restrict r l, mem_quot.mpr ⟨h3, by rwa [restrict_restrict_of_subset hkl]⟩,
      csIter_le_restrict S hl hβ h1, mem_proj.mpr ⟨r, h1, h2, (P S hl).le_refl _ h3⟩⟩

/-- The restricted table belongs to the submodel. -/
theorem Ctx.proj_mem (H : Ctx S hβ C Ω θ N) (hl : l ∈ insert κ κ) (hlb : l ⊆ β) (hlN : l ∈ N)
    (hT : T ∈ N) (hs : s ∈ N) : proj S hβ hl T s ∈ N := by
  have Hl := H.stage hl hlb hlN
  have hne := H.arith.nonempty
  have hω := H.arith.omega
  have h1 := H.carrier
  have h2 := H.order
  have h3 := Hl.carrier
  have h4 := Hl.order
  have h5 := H.res_rel hlN h3
  exact sep_mem_model H.arith.model (prod_mem_submodel H.arith.model h3 hω) (by bdef hne)

/-- The extension property for the restriction of a table, in terms of the conditions which force
that trees meet the line. -/
theorem exists_label_master (ih : ExtendsAt S C Ω B X hl) (H : Ctx S hβ C Ω θ N) (hB : B ∈ N)
    (hX : X ∈ N) (hℓ : IsLine M.carrier C Ω B N ℓ) (hkl : k ⊆ l) (hlb : l ⊆ β) (hkN : k ∈ N)
    (hlN : l ∈ N) (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : ∀ K, IsGeneric (P S hk) K → q ∈ K →
      Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K)))
    (hs : s ∈ N) (hsP : s ∈ (P S hβ).P) (hT : T ∈ N)
    (hpos : PosTable C Ω (P S hβ).P (P S hβ).le T s w₀) :
    ∃ e, Master (P S hl) N k q (restrict s l) e ∧
      FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) l e ∧
      ∀ v, (P S hl).Le v e → (P S hk).Le (restrict v k) (restrict s k) →
        MeetP S hβ (lineRel C ℓ) k T s (nd w₀) (restrict v k) →
        MeetP S hβ (lineRel C ℓ) l T s (nd w₀) v := by
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  have Hl := H.stage hl hlb hlN
  obtain ⟨e, he, hG⟩ := ih hk Hl hB hX hℓ hkl hkN hq hF (H.arith.model.restrict_mem hs hlN)
    (res_mem hl hsP) (H.proj_mem hl hlb hlN hT hs) (posTable_proj hlb hpos)
  refine ⟨e, he, H.fastP hl hlb hlN hO he.2.1 fun K hK heK ↦ (hG K hK heK).1,
    fun v hv hvs hm ↦ meetP_of_forall hlb hv.mem_left fun K hK hvK ↦ ?_⟩
  have heK := hK.upward hvK hv.mem_right hv
  have hvs' : (P S hl).Le v (restrict s l) := by
    refine he.2.2 v hv.mem_left hv ?_
    rw [restrict_restrict_of_subset hkl]
    exact (csIter_le_restrict_self S hk hl hkl hv.mem_left).trans (lift_le hl hkl hvs)
  have hvk := res_mem hk hv.mem_left
  have hvkK : restrict v k ∈ {p | p ∈ (P S hk).P ∧ p ∈ K} := by
    have h := csIter_le_restrict_self S hk hl hkl hv.mem_left
    exact ⟨hvk, hK.upward hvK h.mem_right h⟩
  have h1 := hm.meets (hkl.trans hlb) hO (H.trans hT) hsP
    (csIter_generic_restrict S hk hl hkl hK) hvkK
  rw [quot_restrict hk, ← treeAt_proj hkl hk hK] at h1
  have h2 := (hG K hK heK).2 (hK.upward hvK hvs'.mem_right hvs') h1
  rwa [treeAt_proj (fun _ h ↦ h) hl hK] at h2

end TopologyByExample.Forcing.PartitionTight
