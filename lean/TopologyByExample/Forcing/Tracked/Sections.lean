/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Ultra
public import TopologyByExample.Forcing.Tracked.Compact

/-!
# Sections of the product closure at a missing point

The section is closed in the compactification. If its terminal part
accumulates at a given point, a countable subrelation suffices throughout
a late fibre. Otherwise restrict the first coordinate to a basic neighbourhood
to get a nonempty section supported in the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {E F H A B b z p t r d c : ZFSet.{u}}

namespace Track

/-- The section of the product closure above `z`. -/
def sectionAt (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u}) (R k z E : ZFSet.{u}) :=
  ZFSet.sep (NearUltra V T R k z E) T.K

theorem near_of_adh (h : T.Adh A x) (hh : ∀ y ∈ A, NearUltra V T R k z E y) :
    NearUltra V T R k z E x := by
  intro b hb hxb
  obtain ⟨y, hy, hyb⟩ := h b hb hxb
  exact hh y hy b hb hyb

theorem closed_sectionAt : T.Closed (sectionAt V T R k z E) :=
  ⟨ZFSet.sep_subset, fun _ hx hh ↦ ZFSet.mem_sep.mpr ⟨hx, near_of_adh hh
    fun _ hy ↦ (ZFSet.mem_sep.mp hy).2⟩⟩

theorem omega_mem_ultra {P : ZFSet.{u} → Prop} (hzu : IsUltra V P) : P ZFSet.omega :=
  (hzu.ultra omega_reals).resolve_right fun h ↦
    let ⟨_, hn⟩ := hzu.nonempty h
    (mem_co.mp hn).2 (mem_co.mp hn).1

theorem around_omega (S : PointList V R k) (hzu : IsUltra V (· ∈ z)) :
    Around V R z ZFSet.omega := by
  refine ⟨_, omega_reals, omega_mem_ultra hzu, ?_⟩
  have he : co ZFSet.omega.{u} = ∅ := ZFSet.ext fun n ↦
    ⟨fun h ↦ ((mem_co.mp h).2 (mem_co.mp h).1).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  rw [he]
  exact S.far_empty

theorem definable_near (hT : T.Internal V) (S : PointList V R k) (hz : z ∈ V) :
    Definable2 V (NearUltra V T R k z) := by
  have hB := hT.b_mem
  have hX := hT.x_mem
  have hk := S.filt_mem
  have hr := realsIn_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  unfold NearUltra In
  zfdef [definable_around S.toFarRel hz]

theorem section_mem (hT : T.Internal V) (S : PointList V R k) (hz : z ∈ V) (hE : E ∈ V) :
    sectionAt V T R k z E ∈ V :=
  sep_mem_of_definable ((definable_near hT S hz).app (.const hE) (.var 0)) hT.k_mem

theorem reached (hT : T.Good V) (hc : T.Close V) (S : PointList V R k) (hF : NoFree V R)
    (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) (hE : E ∈ V) (hp : p ∈ T.R)
    (ha : T.Adh (sectionAt V T R k z E ∩ T.X) p) :
    ∃ d ∈ V, d ⊆ E ∧ IsCountableIn V d ∧ ∃ b ∈ aleph1In V,
      ∀ x ∈ T.X, T.At p b x → NearUltra V T R k z d x := by
  have h := inter_mem (section_mem hT.toInternal S hz hE) hT.x_mem
  obtain ⟨A, hA, hs, hAc, hap⟩ := Space.tight_of_close hT hc h
    (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) ha
  obtain ⟨d, hd, hde, hdc, hh⟩ := Space.collect hA hAc hE
    (P := fun x d ↦ NearUltra V T R k z d x)
    ((definable_near hT.toInternal S hz).app (.var 1) (.var 0)) fun x hx ↦ by
      obtain ⟨ha, hx⟩ := ZFSet.mem_inter.mp (hs hx)
      obtain ⟨e, he, hes, hec, hh⟩ := tight_near hT S hF hz hzu hE hx (ZFSet.mem_sep.mp ha).2
      exact ⟨e, (mem_cntSubsetsIn hE).mpr ⟨he, hes, hec⟩, hh⟩
  obtain ⟨b, hb, hsat⟩ := hT.sat A hA (fun _ hx ↦ (ZFSet.mem_inter.mp (hs hx)).2) hAc p hp hap
  refine ⟨d, hd, hde, hdc, b, hb, fun x hx hat ↦ near_of_adh (hsat x hx hat) ?_⟩
  intro y hy c hcb hyc W hW hi
  obtain ⟨e, he, hh⟩ := hh y hy
  obtain ⟨a, ha, η, hη, hac, hi, hh⟩ := hh c hcb hyc W hW hi
  exact ⟨a, ha, η, hη, hac, hi, he hh⟩

/-- If the terminal part does not accumulate at `p`, restrict the first coordinate. -/
theorem supported (hT : T.Good V) (S : PointList V R k) (hzu : IsUltra V (· ∈ z))
    (hE : E ∈ V) (hp : p ∈ T.R) (hh : NearUltra V T R k z E p)
    (ha : ¬ T.Adh (sectionAt V T R k z E ∩ T.X) p) :
    ∃ F ∈ V, sectionAt V T R k z F ⊆ T.R ∧ p ∈ sectionAt V T R k z F := by
  unfold Space.Adh at ha
  push Not at ha
  obtain ⟨b, hb, hpb, hnone⟩ := ha
  have hbV := trans hT.b_mem hb
  have h1 := aleph1In_mem (M := V)
  let F := E ∩ ZFSet.prod b (aleph1In V)
  refine ⟨F, inter_mem hE (prod_mem hbV h1), fun x hx ↦ ?_, ZFSet.mem_sep.mpr
    ⟨(ZFSet.mem_sdiff.mp (hT.rem ▸ hp)).1, fun c hc hpc W hW hWz ↦ ?_⟩⟩
  · obtain ⟨hx, hh⟩ := ZFSet.mem_sep.mp hx
    have hxb : x ∈ b := (hT.clopen b hb).1.2 x hx fun c hc hxc ↦ by
      obtain ⟨y, -, η, -, hyc, -, he⟩ := hh c hc hxc _ omega_reals (around_omega S hzu)
      exact ⟨y, (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp he).2).1, hyc⟩
    rw [hT.rem]
    refine ZFSet.mem_sdiff.mpr ⟨hx, fun hx' ↦ hnone x (ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hx, fun c hc hxc W hW hWz ↦ ?_⟩, hx'⟩) hxb⟩
    obtain ⟨y, hy, η, hη, hyc, hi, he⟩ := hh c hc hxc W hW hWz
    exact ⟨y, hy, η, hη, hyc, hi, (ZFSet.mem_inter.mp he).1⟩
  · obtain ⟨u, hu, hpu, hus⟩ := hT.refine c hc b hb p hpc hpb
    obtain ⟨y, hy, η, hη, hyu, hi, he⟩ := hh u hu hpu W hW hWz
    obtain ⟨hyc, hyb⟩ := ZFSet.mem_inter.mp (hus hyu)
    exact ⟨y, hy, η, hη, hyc, hi, ZFSet.mem_inter.mpr ⟨he, ZFSet.pair_mem_prod.mpr ⟨hyb, hη⟩⟩⟩

end Track

end TopologyByExample.Forcing.Tracked
