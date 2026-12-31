/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigMinimal
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import Mathlib.Tactic

/-!
# Completeness by collecting the limiting coordinates

After one translation, a Cauchy filter is supported in the subgroup of
diagonal vectors and kernel elements. Each individual coordinate is then
eventually constant. The last Boolean factor is compact.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


open SemiBoolean

namespace Family

variable {F : Family}

namespace J

theorem agree {g h : F.J} {n : ℕ} (hx : g⁻¹ * h ∈ B F n) (i : ℕ) (hi : i < n) :
    g.v.val i = h.v.val i ∧ g.d.val i = h.d.val i := by
  generalize hb : g⁻¹ * h = b at hx
  obtain ⟨hv, hd⟩ := hx.2.2.2 i hi
  rw [show h = g * b by rw [← hb, mul_inv_cancel_left]]
  simp [mul_v, mul_d, hv, hd]

theorem cancel {g h : F.J} (hg : g ∈ B F 0) (hh : h ∈ B F 0) (n : ℕ)
    (he : ∀ i < n, g.v.val i = h.v.val i ∧ g.d.val i = h.d.val i) :
    g⁻¹ * h ∈ B F n := by
  have hk := (B F 0).mul_mem ((B F 0).inv_mem hg) hh
  refine ⟨hk.1, hk.2.1, hk.2.2.1, fun i hi ↦ ?_⟩
  obtain ⟨hu, hd⟩ := he i hi
  have ha (i) : (g.d⁻¹).val i ∈ F.K i := (F.K i).inv_mem (hg.2.2.1 i)
  simp [mul_v, mul_d, inv_v, inv_d, actRow_fix ha, hu, hd]

/-- The affine group is complete even for the left uniformity. -/
theorem complete {A : Type} {l : Filter A} [l.NeBot] (u : A → F.J)
    (hc : Tendsto (fun p : A × A ↦ (u p.1)⁻¹ * u p.2) (l ×ˢ l) (𝓝 1)) :
    ∃ g, Tendsto u l (𝓝 g) := by
  have small (n) : ∃ S ∈ l, ∀ x ∈ S, ∀ y ∈ S, (u x)⁻¹ * u y ∈ B F n := by
    obtain ⟨S, hs, he⟩ := mem_prod_self_iff.mp (hc (basic_mem n))
    exact ⟨S, hs, fun x hx y hy ↦ he (a := (x,y)) ⟨hx, hy⟩⟩
  choose S hs he using small
  obtain ⟨a, ha⟩ := Filter.nonempty_of_mem (hs 0)
  let w (x) := (u a)⁻¹ * u x
  have hw : ∀ᶠ x in l, w x ∈ B F 0 := mem_of_superset (hs 0) fun _ hx ↦ he 0 _ ha _ hx
  have both (i : ℕ) : ∃ x, w x ∈ B F 0 ∧ x ∈ S (i + 1) :=
    (hw.and (show ∀ᶠ x in l, x ∈ S (i+1) from hs _)).exists
  choose b hb hb' using both
  let g : F.J := ⟨0,
    ⟨fun i ↦ (w (b i)).v.val i, Eventually.of_forall (fun i ↦ (hb i).2.1 i)⟩,
    ⟨fun i ↦ (w (b i)).d.val i, Eventually.of_forall (fun i ↦ (hb i).2.2.1 i)⟩⟩
  have hg : g ∈ B F 0 :=
    ⟨rfl, fun i ↦ (hb i).2.1 i, fun i ↦ (hb i).2.2.1 i, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  have coor (i : ℕ) : ∀ᶠ x in l, g.v.val i = (w x).v.val i ∧ g.d.val i = (w x).d.val i := by
    filter_upwards [hs (i + 1)] with x hx
    refine agree (g := w (b i)) (h := w x) (n := i + 1) ?_ i (Nat.lt_succ_self _)
    rw [show (w (b i))⁻¹ * w x = (u (b i))⁻¹ * u x by unfold w; group]
    exact he _ _ (hb' i) _ hx
  have ht : Tendsto (fun x ↦ g⁻¹ * w x) l (𝓝 1) := by
    intro U hu
    obtain ⟨n, hn⟩ := basic.mp hu
    apply Filter.mem_map.mpr
    filter_upwards [hw, (eventually_all_finset (Finset.range n)).mpr (fun i _ ↦ coor i)]
      with x hx heq
    exact hn (cancel hg hx n fun i hi ↦ heq i (Finset.mem_range.mpr hi))
  refine ⟨u a * g, ?_⟩
  simpa [w] using (ht.const_mul g).const_mul (u a)

end J

/-- The full semidirect product is Raĭkov complete. -/
theorem complete (F : Family) : IsRaikovCompleteGroup F.Bundle := by
  refine ⟨inferInstance, inferInstance, fun Y _ _ φ _ _ hφ ↦ isClosed_of_closure_subset
    fun y hy ↦ ?_⟩
  have : (comap φ (𝓝 y)).NeBot :=
    comap_neBot_iff_frequently.mpr (mem_closure_iff_frequently.mp hy)
  let u := Ultrafilter.of (comap φ (𝓝 y))
  let l : Filter F.Bundle := u
  have hl : Tendsto φ l (𝓝 y) := tendsto_comap.mono_left (Ultrafilter.of_le _)
  have ht : Tendsto (fun p : F.Bundle × F.Bundle ↦ p.1⁻¹ * p.2) (l ×ˢ l) (𝓝 1) := by
    rw [hφ.isInducing.nhds_eq_comap, map_one, tendsto_comap_iff]
    have hh := (hl.comp tendsto_fst).inv.mul (hl.comp (tendsto_snd (f := l) (g := l)))
    simpa [comp_def] using hh
  have hp : Continuous (proj (X := J.Places F) (H := F.J)) := continuous_h
  have hq := (hp.tendsto 1).comp ht
  rw [map_one] at hq
  obtain ⟨d, hd⟩ := J.complete (F := F) (l := l) (fun g ↦ g.h) (hq.congr
    (fun p ↦ by simp [proj, mul_h, inv_h]))
  let v := u.map Semi.a
  have hv : Tendsto Semi.a l (𝓝 v.lim) := v.le_nhds_lim
  have hw : Tendsto id l (𝓝 (⟨v.lim, d⟩ : F.Bundle)) :=
    homeo.isInducing.tendsto_nhds_iff.mpr (hv.prodMk_nhds hd)
  exact ⟨_, tendsto_nhds_unique ((hφ.continuous.tendsto _).comp hw) hl⟩

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
