/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Quotient
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Spaces.EarringTorus.Negative
import all TopologyByExample.Spaces.EarringTorus.Lift
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.HomotopyMoreCross

/-!
# The pinch in a quotient earring torus

Forgetting the base coordinate gives a continuous map to the earring
torus over a point. Its fibres over the rim are singletons. A neighbourhood
missing a rim point therefore admits the same circle retraction as in the
Hausdorff construction, even for a non-Hausdorff base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology unitInterval
open scoped OnePoint

namespace TopologyByExample.EarringTorus

open HomeoGroups

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)

private theorem forget_mem (y : Space a) : ((), y.val.2) ∈ range (draw (Path.refl ())) := by
  obtain ⟨k | ⟨r,t⟩ | ⟨t,z⟩, rfl⟩ := glue_surjective a y
  · exact ⟨.inl (), rfl⟩
  · exact ⟨.inr (.inl (r,t)), rfl⟩
  · exact ⟨.inr (.inr (t,z)), rfl⟩

private def forgetBase : C(QSpace a, Space (Path.refl ())) :=
  ⟨fun y ↦ ⟨((), ((pack a).symm y).val.2), forget_mem a _⟩,
    (continuous_const.prodMk (continuous_subtypeVal.comp (qunpack a)).snd).subtype_mk _⟩

private theorem forget_rim {y : QSpace a} {s : I} (he : forgetBase a y = rim (Path.refl ()) s) :
    y = pack a (rim a s) := by
  have h : ((pack a).symm y).val.2 = (rim a s).val.2 := congrArg (fun z ↦ z.val.2) he
  have angle {t : I} (ht : bend 1 t = bend 1 s) : a t = a s := by
    rcases bend_eq one_ne_zero ht with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> simp
  apply (pack a).symm.injective
  rw [Equiv.symm_apply_apply]
  apply Subtype.ext
  refine Prod.ext ?_ h
  obtain ⟨k | ⟨r,t⟩ | ⟨t,z⟩, hk⟩ := glue_surjective a ((pack a).symm y) <;> rw [← hk] at h ⊢
  · exact (zero_ne_one (α := ℝ) (congrArg Prod.fst h)).elim
  · have hr : r = 1 := Subtype.ext (congrArg Prod.fst h)
    subst r
    exact angle (congrArg (fun q ↦ q.2.1) h)
  · exact angle (congrArg (fun q ↦ q.2.1) h)

private def qinitial : C(Lines, QSpace a) :=
  ⟨fun e ↦ pack a (initial a e), (qsheet a).comp
    (continuous_const.prodMk earringHomeomorph.continuous)⟩

variable {a} {S : Set (QSpace a)}

private theorem qcontains_line (h : S ∈ 𝓝 (pack a (rim a 0))) :
    ∃ n : ℕ, ∀ u : OnePoint ℝ, qinitial a (OnePoint.map (Prod.mk n) u) ∈ S := by
  have h₀ : qinitial a ∞ = pack a (rim a 0) := by
    change pack a (sheet a 0 (earringHomeomorph ∞)) = _
    rw [earring_infty, sheet_origin]
  rw [← h₀] at h
  obtain ⟨C, ⟨-, hc⟩, hC⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp
    ((qinitial a).continuous.continuousAt.preimage_mem_nhds h)
  obtain ⟨n, hn⟩ := (hc.image continuous_fst).finite_of_discrete.exists_notMem
  refine ⟨n, fun u ↦ hC ?_⟩
  induction u using OnePoint.rec with
  | infty => exact Or.inr rfl
  | coe y => exact Or.inl ⟨(n,y), fun hy ↦ hn ⟨(n,y), hy, rfl⟩, rfl⟩

private theorem qcontains_rim (h : S ∈ 𝓝 (pack a (rim a 0))) (hS : SimplyConnectedSpace S) :
    ∀ t : I, pack a (rim a t) ∈ S := by
  intro s
  by_contra hmiss
  have hs : 0 < s := lt_of_le_of_ne (bot_le : (0 : I) ≤ s)
    (fun he ↦ hmiss (he ▸ mem_of_mem_nhds h))
  obtain ⟨n, hn⟩ := qcontains_line h
  let i : C(OnePoint ℝ, S) := ⟨fun u ↦ ⟨_, hn u⟩,
    ((qinitial a).continuous.comp (line_continuous n)).subtype_mk _⟩
  let r : C(S, OnePoint ℝ) :=
    ⟨fun p ↦ (cut n s (Path.refl ())).lift (forgetBase a p.val),
      (continuousOn_cut n s (Path.refl ()) hs).comp_continuous
        ((forgetBase a).continuous.comp continuous_subtypeVal)
        (fun p he ↦ hmiss (forget_rim a he ▸ p.property))⟩
  obtain ⟨g⟩ := Circle.nonempty_onePoint_real_homeomorph
  refine HomotopyMore.retractCircle (i.comp g.symm.toContinuousMap)
    (g.toContinuousMap.comp r) ?_ hS
  intro u
  exact (congrArg g (cut_initial (a := Path.refl ()) n hs (g.symm u))).trans
    (g.apply_symm_apply _)

/-- The quotient earring torus over an essential loop has no simply connected
neighbourhood at the pinch. -/
theorem qnot_weak (a : Path x x) (ha : ¬a.Homotopic (Path.refl x)) :
    ¬LocalHomotopy.WeakLocalSimple (QSpace a) := by
  intro hw
  obtain ⟨S, h, hS⟩ := hw (pack a (rim a 0))
  have hr := qcontains_rim h hS
  let y : S := ⟨_, hr 0⟩
  let p : Path y y := ⟨⟨fun t ↦ ⟨_, hr t⟩, (qrim a).subtype_mk _⟩,
    rfl, Subtype.ext (congrArg (pack a) (rim_ends a))⟩
  let f : C(S, K) := (proj a).comp ⟨fun z ↦ (pack a).symm z.val,
    (qunpack a).comp continuous_subtypeVal⟩
  exact ha (LocalHomotopy.loop_map p a f a.source.symm
    (SimplyConnectedSpace.paths_homotopic _ _) (fun _ ↦ rfl))

end TopologyByExample.EarringTorus
