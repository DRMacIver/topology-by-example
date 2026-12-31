/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.ProfileParaLifting
import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Tactic

/-!
# Products of pseudo-ℵ₁-compact paratopological P-groups

A Δ-system of finite supports reduces the problem to simultaneous
approximation in finitely many coordinates. Clopen stabilization in
each successive coordinate supplies this approximation.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ParaInversion

open ArhangelskiiTkachenkoGroups2
open TopologyByExample.DowkerAlephTwo (Omega1 countable_Iio_omega1 mk_omega1)
open TopologicalSpace

open Solutions.TbeOp2343

variable {ι : Type} {G : ι → Type} [∀ a, Group (G a)] [∀ a, TopologicalSpace (G a)]
  [∀ a, IsTopologicalGroup (G a)]

private lemma uniformize (hp : ∀ a, IsPSpace (G a))
    (ha : ∀ a, IsPseudoAlephOneCompact (G a))
    {H : ∀ a, Omega1 → Subgroup (G a)}
    (ho : ∀ a i, IsOpen (H a i : Set (G a))) (hm : ∀ a, Antitone (H a))
    (A : Omega1 → Set (∀ a, G a)) (hA : Monotone A) (S : Finset ι)
    (hc : ∀ x : (∀ a, G a), ∃ i, ∀ y : (∀ a, G a), (∀ a ∈ S, (x a)⁻¹ * y a ∈ H a i) → y ∈ A i) :
    ∃ i, ∀ y, y ∈ A i := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    obtain ⟨i, hi⟩ := hc (fun _ ↦ 1)
    exact ⟨i, fun y ↦ hi y (by simp)⟩
  | @insert a S _ ih =>
    apply ih
    intro x
    let B (i : Omega1) := {u : G a | ∀ y : (∀ b, G b), (∀ b ∈ S, (x b)⁻¹ * y b ∈ H b i) →
      u⁻¹ * y a ∈ H a i → y ∈ A i}
    have hb (i) : IsClopen (B i) := by
      refine clopen_saturated (ho a i) ?_
      intro u v huv h y hy hv
      exact h y hy (by simpa using (H a i).mul_mem huv hv)
    have hb' : Monotone B :=
      fun _ _ hij _ h y hy hv ↦ hA hij
        (h y (fun b h ↦ hm b hij (hy b h)) (hm a hij hv))
    have cov (u) : ∃ i, u ∈ B i := by
      obtain ⟨i, hi⟩ := hc (update x a u)
      refine ⟨i, fun y hy hu ↦ hi y ?_⟩
      intro b hb
      by_cases h : b = a
      · subst b
        simpa using hu
      rw [update_of_ne h]
      exact hy b ((Finset.mem_insert.mp hb).resolve_left h)
    obtain ⟨i, hi⟩ := stabilize (hp a) (ha a) B hb hb' cov
    exact ⟨i, fun y hy ↦ hi (y a) y hy (by simp)⟩

private lemma root (hp : ∀ a, IsPSpace (G a))
    (ha : ∀ a, IsPseudoAlephOneCompact (G a))
    {H : ∀ a, Omega1 → Subgroup (G a)}
    (ho : ∀ a i, IsOpen (H a i : Set (G a))) (hm : ∀ a, Antitone (H a))
    (R : Finset ι) (p : Omega1 → ∀ a, G a) :
    ∃ x : (∀ a, G a), ∀ i, ∃ j ≥ i, ∀ a ∈ R, (x a)⁻¹ * p j a ∈ H a i := by
  by_contra! h
  let A (i : Omega1) := {x : ∀ a, G a | ∀ j ≥ i,
    ¬ ∀ a ∈ R, (x a)⁻¹ * p j a ∈ H a i}
  have hA : Monotone A := fun _ _ hij _ hx _ hk hy ↦
    hx _ (hij.trans hk) fun a ha ↦ hm a hij (hy a ha)
  have hc (x : ∀ a, G a) : ∃ i, ∀ y : (∀ a, G a), (∀ a ∈ R, (x a)⁻¹ * y a ∈ H a i) → y ∈ A i := by
    obtain ⟨i, hi⟩ := h x
    refine ⟨i, fun y hy j hj hs ↦ ?_⟩
    obtain ⟨a, har, ha⟩ := hi j hj
    exact ha (by simpa using (H a i).mul_mem (hy a har) (hs a har))
  obtain ⟨i, hi⟩ := uniformize hp ha ho hm A hA R hc
  exact hi (p i) i le_rfl (by simp)

private lemma basic (hp : ∀ a, IsPSpace (G a))
    {U : Set (∀ a, G a)} {x : ∀ a, G a} (hu : U ∈ 𝓝 x) :
    ∃ (F : Finset ι) (W : ∀ a, Subgroup (G a)), (∀ a, IsOpen (W a : Set (G a))) ∧
      ∀ y : (∀ a, G a), (∀ a ∈ F, (x a)⁻¹ * y a ∈ W a) → y ∈ U := by
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨F, V, hv, hs⟩ := hu
  have h (a : ι) : (x a * ·) ⁻¹' V a ∈ 𝓝 (1 : G a) :=
    (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds
      (by simpa using hv a)
  choose W ho hw using fun a ↦ exists_openSubgroup_subset (hp a) (h a)
  refine ⟨F, W, ho, fun y hy ↦ hs (fun a ha ↦ ?_)⟩
  have : x a * ((x a)⁻¹ * y a) ∈ V a := hw a (hy a ha)
  simpa using this

private lemma impossible [DecidableEq ι] (hp : ∀ a, IsPSpace (G a))
    (ha : ∀ a, IsPseudoAlephOneCompact (G a))
    (U : Omega1 → Set (∀ a, G a)) (R : Finset ι)
    (F : Omega1 → Finset ι) (D : Omega1 → ∀ a, Subgroup (G a))
    (p : Omega1 → ∀ a, G a)
    (hd : ∀ i a, IsOpen (D i a : Set (G a)))
    (hs : ∀ i, ∀ y : (∀ a, G a), (∀ a ∈ F i, (p i a)⁻¹ * y a ∈ D i a) → y ∈ U i)
    (hΔ : Pairwise (fun i j ↦ Disjoint (F i \ R) (F j \ R)))
    (hu : IsDiscreteFamily U) : False := by
  let H (a : ι) (i : Omega1) := ⨅ j ∈ Iio i, D j a
  have ho (a i) : IsOpen (H a i : Set (G a)) :=
    open_meet (hp a) (countable_Iio_omega1 i) (H := fun j ↦ D j a) fun j _ ↦ hd j a
  have hm (a) : Antitone (H a) := by
    intro i j hij
    exact le_iInf₂ fun k hk ↦ iInf₂_le k (show k ∈ Iio j from hk.trans_le hij)
  obtain ⟨x, hx⟩ := root hp ha ho hm R p
  obtain ⟨V, hv, hV, hdis⟩ := hu x
  obtain ⟨S, W, hw, hw'⟩ := basic hp (hv.mem_nhds hV)
  choose k hk using fun a ↦ lift_cosets (hp a) (ha a) (ho a) (hm a) (W a) (hw a)
  let T := {j | (V ∩ U j).Nonempty}
  have ht : T.Subsingleton := fun _ h _ h' ↦ hdis _ _ h h'
  let E (a : ι) := {j | a ∈ F j \ R}
  have he (a) : (E a).Subsingleton := by
    intro i hi j hj
    exact by_contra fun h ↦ Finset.disjoint_left.mp (hΔ h) hi hj
  obtain ⟨i, hi⟩ := bound ((ht.countable.union (S.countable_toSet.image k)).union
    (S.countable_toSet.biUnion fun a _ ↦ (he a).countable))
  obtain ⟨j, hj, h'⟩ := hx i
  obtain ⟨l, hl⟩ := bound (countable_singleton j)
  have hy (a : ι) : ∃ y : G a, (a ∈ S → (x a)⁻¹ * y ∈ W a) ∧
      (a ∈ F j → (p j a)⁻¹ * y ∈ D j a) := by
    by_cases hS : a ∈ S
    · by_cases hF : a ∈ F j
      · have har : a ∈ R := by
          by_contra hn
          exact hj.not_gt (hi j (Or.inr
            (mem_iUnion₂.mpr ⟨a, hS, Finset.mem_sdiff.mpr ⟨hF, hn⟩⟩)))
        have hki := hi _ (Or.inl (Or.inr (mem_image_of_mem k (show a ∈ (S : Set ι) from hS))))
        obtain ⟨w, hw, hw'⟩ := hk a _ (hm a hki.le (h' a har))
        refine ⟨x a * w, fun _ ↦ by simpa using hw, fun _ ↦ ?_⟩
        have hdj : H a l ≤ D j a := iInf₂_le j (hl _ rfl)
        simpa [mul_assoc] using hdj (hw' l)
      exact ⟨x a, fun _ ↦ by simp, fun h ↦ (hF h).elim⟩
    exact ⟨p j a, fun h ↦ (hS h).elim, fun _ ↦ by simp⟩
  choose y hy₁ hy₂ using hy
  exact hj.not_gt (hi j (Or.inl (Or.inl ⟨y, hw' _ hy₁, hs _ _ hy₂⟩)))


open Cardinal

/-- Arbitrary products of regular pseudo-ℵ₁-compact paratopological
P-groups remain pseudo-ℵ₁-compact. -/
public theorem op4169 : ProductPseudoAlephOneCompactParatopologicalPGroups := by
  classical
  intro ι G _ _ hg I U ho hd
  have hp (a) := (hg a).2.2.2.1
  have ha (a) := (hg a).2.2.2.2
  have hg' (a) : IsTopologicalGroup (G a) := by
    have := (hg a).2.1
    exact topological (hg a).1 (hp a) (ha a)
  by_contra hn
  have hc : ℵ₁ ≤ #(univ : Set I) := by
    rw [mk_univ, aleph_one_le_iff, aleph0_lt_mk_iff]
    exact ⟨hn⟩
  choose p h using fun i ↦ (ho i).2
  choose F D hD hs using fun i ↦ basic hp ((ho i).1.mem_nhds (h i))
  obtain ⟨T, _, ht, R, _, hΔ⟩ := Morita.exists_deltaSystem
    isRegular_aleph_one aleph0_lt_aleph_one hc F
  obtain ⟨e⟩ := (Cardinal.le_def Omega1 T).mp (mk_omega1.trans_le ht)
  let f (i) := (e i).val
  have hf : Injective f := fun _ _ h ↦ e.injective (Subtype.ext h)
  refine impossible hp ha (U ∘ f) R (F ∘ f) (D ∘ f) (p ∘ f)
    (fun i ↦ hD (f i)) (fun i ↦ hs (f i)) ?_ ?_
  · exact fun i j hij ↦ hΔ (e i).property (e j).property (hf.ne hij)
  intro x
  obtain ⟨V, hv, hx, h⟩ := hd x
  exact ⟨V, hv, hx, fun _ _ hi hj ↦ hf (h _ _ hi hj)⟩

assert_standard_axioms op4169

end TopologyByExample.OpenProblems.Resolved.ParaInversion
