/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileTwistTests
public import Mathlib.Topology.Instances.ZMod
import Mathlib.Tactic

/-!
# Cyclic subgroups from a family of circle tests

By Kronecker's theorem arbitrary integer multiples of a torus generator
are dense, even on restricting to multiples of a fixed nonzero integer.
Congruence tests in the other coordinates can therefore be imposed
without losing density in one distinguished circle.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.TwistedDetermination


@[expose] public section

namespace Parameters

/-- The additive circle. -/
abbrev T := UnitAddCircle

/-- The horizontal two-dimensional torus. -/
abbrev A := T × T

/-- All positive finite cyclic tests. -/
abbrev Residues := (n : ℕ) → ZMod (n + 1)

variable (p : Parameters)

/-- Parameters retained for testing vertical coefficients. -/
abbrev J := {s : p.S // s ≠ p.u}

/-- The product of the vertical circle and congruence factors. -/
abbrev B := (p.J → T) × Residues

/-- The vertical generator in the test factors. -/
def P : p.B := (fun i => i.val.val, 1)

/-- The horizontal generator in the torus. -/
def L : A := (p.u.val, p.v.val)

/-- The torus component of the vertical generator. -/
def R : A := (0, p.u.val)

theorem smul_surjective {a : ℤ} (ha : a ≠ 0) : Surjective (fun z : T => a • z) := by
  intro z
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective z
  refine ⟨((x / a : ℝ) : T), ?_⟩
  dsimp only
  rw [← AddCircle.coe_zsmul, zsmul_eq_mul, mul_div_cancel₀ _ (Int.cast_ne_zero.mpr ha)]

theorem dense_full {a : ℤ} (ha : a ≠ 0) :
    DenseRange (fun n : ℤ => (n * a) • (Subtype.val : p.S → T)) := by
  have hd : DenseRange (fun n : ℕ => n • (Subtype.val : p.S → T)) :=
    PowerSubspace.dense_nsmul p.lin
  have hs : Surjective (fun f : p.S → T => a • f) := by
    intro g
    choose w hw using fun i => smul_surjective ha (g i)
    exact ⟨w, funext hw⟩
  refine Dense.mono ?_ (hs.denseRange.comp hd (continuous_zsmul _))
  rintro _ ⟨n, rfl⟩
  exact ⟨n, by simp [mul_comm _ a, mul_smul]⟩

theorem dense_L {a : ℤ} (ha : a ≠ 0) :
    DenseRange fun n : ℤ => (n * a) • p.L := by
  classical
  let f (g : p.S → T) := (g p.u, g p.v)
  have hf : Surjective f := by
    rintro ⟨s,t⟩
    exact ⟨fun i => if i = p.u then s else t, by simp [f, p.ne]⟩
  exact hf.denseRange.comp (p.dense_full ha)
    ((continuous_apply p.u).prodMk (continuous_apply p.v))

theorem approach (t : T) :
    (t, (0 : p.B)) ∈ closure (range fun n : ℤ => (n • p.u.val, n • p.P)) := by
  classical
  rw [mem_closure_iff_nhds]
  intro U hu
  rw [nhds_prod_eq] at hu
  obtain ⟨A, ha, B, hb, h⟩ := Filter.mem_prod_iff.mp hu
  rw [show (0 : p.B) = (0,0) from rfl, nhds_prod_eq] at hb
  obtain ⟨V, hv, W, hw, h'⟩ := Filter.mem_prod_iff.mp hb
  obtain ⟨O, ho, hO, ho'⟩ := mem_nhds_iff.mp hw
  obtain ⟨F, u, hF, hs⟩ := isOpen_pi_iff.mp hO _ ho'
  let a := ∏ i ∈ F, ((i+1 : ℕ) : ℤ)
  have ha' : a ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => by positivity
  let g (z : p.S → T) := (z p.u, fun i : p.J => z i.val)
  have hg : Continuous g := (continuous_apply p.u).prodMk
    (continuous_pi fun i => continuous_apply i.val)
  let z (i : p.S) := if i = p.u then t else 0
  have eq : g z = (t,0) := Prod.ext (ite_eq_left rfl)
    (funext fun i => ite_eq_right i.property)
  have hn : g ⁻¹' (A ×ˢ V) ∈ 𝓝 z := (hg.tendsto z) (eq.symm ▸
    (show A ×ˢ V ∈ 𝓝 (t,0) by rw [nhds_prod_eq]; exact prod_mem_prod ha hv))
  obtain ⟨_, ⟨n, rfl⟩, ht, ht'⟩ := Dense.inter_nhds_nonempty (p.dense_full ha') hn
  refine ⟨_, h (a := ((n*a) • p.u.val, (n*a) • p.P)) ⟨ht, h' ⟨ht', ?_⟩⟩, n*a, rfl⟩
  apply ho
  apply hs
  intro i hi
  have he : (n*a) • (1 : ZMod (i+1)) = 0 := by
    rw [zsmul_eq_mul, mul_one, ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact dvd_mul_of_dvd_right (Finset.dvd_prod_of_mem (fun i => ((i+1:ℕ):ℤ)) hi) n
  change (n*a) • (1 : ZMod (i+1)) ∈ u i
  rw [he]
  exact (hF i hi).2

theorem P_injective : Injective (fun n : ℤ => n • p.P) := by
  intro a b h
  exact p.lin.smul_left_injective p.v
    (congrArg (fun z : p.B => z.1 ⟨p.v,p.ne⟩) h)

theorem compact_finite {C : Set p.B} (hc : IsCompact C)
    (h : C ⊆ range (fun n : ℤ => n • p.P)) : C.Finite := by
  choose k hk using fun x : C => h x.property
  dsimp only at hk
  have hki : Injective k := by
    intro x y he
    exact Subtype.ext ((hk x).symm.trans (he ▸ hk y))
  let f (x : C) := x.val.1 ⟨p.v, p.ne⟩
  have hf : Continuous f := (continuous_apply _).comp (continuous_subtypeVal.fst)
  have hfi : Injective f := by
    intro x y he
    apply hki
    apply p.lin.smul_left_injective p.v
    change (k x • p.P).1 ⟨p.v, p.ne⟩ = (k y • p.P).1 ⟨p.v, p.ne⟩
    rwa [hk, hk]
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : FirstCountableTopology C := (hf.isClosedEmbedding hfi).isEmbedding.firstCountableTopology
  by_contra hinf
  let b := Set.Infinite.natEmbedding C hinf
  obtain ⟨x, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq b
  have hinj : Injective (fun n => k (b (φ n)) - k x) :=
    fun _ _ e => hφ.injective (b.injective (hki (sub_left_inj.mp e)))
  apply p.tests _ _ hinj
  intro z hz
  have hg : Continuous fun y : C => y.val.1 ⟨z, hz⟩ :=
    (continuous_apply _).comp continuous_subtypeVal.fst
  have he (y : C) : k y • z.val = y.val.1 ⟨z,hz⟩ :=
    congrArg (fun w : p.B => w.1 ⟨z,hz⟩) (hk y)
  simpa only [Function.comp_def, sub_smul, he, sub_self] using
    ((hg.tendsto _).comp ht).sub (tendsto_const_nhds (x := x.val.1 ⟨z,hz⟩))

end Parameters

end

end TopologyByExample.OpenProblems.Resolved.TwistedDetermination
