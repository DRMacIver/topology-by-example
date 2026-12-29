/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Recursion
public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Topology

/-!
# Sequentiality and the obstruction to a diagonal

At the end of the recursion a sequentially closed set missing zero
is separated from zero. This suffices at all points by translation.
A set meeting each row of the first array finitely also misses a
neighbourhood of zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

variable {p : Stage} {t : TopologicalSpace G}

private theorem sequential (hp : p.Good) (hd : ∀ A, p.Decides A)
    (hg : @IsTopologicalAddGroup G t _) (ht : t ≤ initial) (hl : @nhds G t 0 = p.l) :
    @SequentialSpace G t := by
  let _ := t
  have hs (z) (hz : z ∈ p.S) : Tendsto z atTop (𝓝 0) := by
    rw [hl]
    exact hp.conv z hz
  have sep {A : Set G} (ha : IsSeqClosed A) (hn : 0 ∉ A) : Aᶜ ∈ 𝓝 (0 : G) := by
    rcases hd A hn (open_on_of_seq hg ht hs ha) with h | ⟨z,hz,h⟩
    · rwa [hl]
    exact (hn (ha (fun i ↦ (h i).1) (hs z hz))).elim
  refine ⟨fun A ha ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)⟩
  have hc : Continuous (fun y : G ↦ x + y) := continuous_const.add continuous_id
  have h₀ : 0 ∉ (fun y : G ↦ x + y) ⁻¹' A := by simpa using (show x ∉ A from hx)
  have hh := sep (ha.preimage hc.seqContinuous) h₀
  have ht' : Tendsto (fun y : G ↦ y - x) (𝓝 x) (𝓝 0) := by
    simpa only [Pi.sub_apply,id_eq,sub_self] using!
      (continuous_id.sub continuous_const : Continuous (fun y : G ↦ y - x)).tendsto x
  filter_upwards [ht'.eventually hh] with y hy
  change x + (y - x) ∉ A at hy
  rwa [add_sub_cancel] at hy

private theorem avoid (hp : p.Good) (hd : ∀ A, p.Decides A)
    {r : ℕ → ℕ} (hr : Tendsto r atTop atTop) (k : ℕ → ℕ) :
    ¬ Tendsto (fun i ↦ u (r i) (k i)) atTop p.l := by
  let a (i : ℕ) := u (r i) (k i)
  have hn : 0 ∉ range a := by
    rintro ⟨i,hi⟩
    exact u_ne _ _ hi
  have ho : OpenOn p.S (range a)ᶜ := by
    intro b
    obtain ⟨m,hm⟩ := hp.bd b
    obtain ⟨N,hN⟩ := eventually_atTop.mp (hr.eventually (eventually_ge_atTop m))
    rw [Set.sdiff_compl]
    refine (((finite_Iio N).image a).subset ?_).isClosed
    rintro _ ⟨hx,i,rfl⟩
    exact ⟨i,lt_of_not_ge (fun hi ↦ hm _ (hN i hi) _ hx),rfl⟩
  intro h
  rcases hd (range a) hn ho with hs | ⟨z,_,hz⟩
  · obtain ⟨i,hi⟩ := (h.eventually hs).exists
    exact hi (mem_range_self i)
  obtain ⟨i,hi⟩ := (hz 0).1
  exact (hz 0).2 (by rw [← hi]; rfl)

/-- Properties used to test the two arrays. -/
structure Example (t : TopologicalSpace G) : Prop where
  group : @IsTopologicalAddGroup G t _
  t2 : @T2Space G t
  finer : t ≤ initial
  seq : @SequentialSpace G t
  null : ∀ r, Tendsto (u r) atTop (@nhds G t 0)
  tails : ∀ V ∈ @nhds G t 0, Rows V
  diag : ∀ r : ℕ → ℕ, Tendsto r atTop atTop → ∀ k : ℕ → ℕ,
    ¬ Tendsto (fun i ↦ u (r i) (k i)) atTop (@nhds G t 0)

theorem example_of_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ t, Example t := by
  obtain ⟨p,hp,hd⟩ := Stage.construct hCH
  obtain ⟨t,hg,ht,hl⟩ := hp.adm.topology
  refine ⟨t,hg,t2Space_antitone ht inferInstance,ht,sequential hp hd hg ht hl,?_,?_,?_⟩
  · rw [hl]
    exact fun r ↦ hp.conv _ (hp.rows (mem_range_self r))
  · rw [hl]
    exact fun _ h ↦ hp.adm.rows h
  · rw [hl]
    exact fun _ hr k ↦ avoid hp hd hr k

end TopologyByExample.OpenProblems.Resolved.VanDouwen
