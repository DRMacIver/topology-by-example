/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle002
import all TopologyByExample.Spaces.LeafBundle002

/-!
# Limits of pairs in Rudin's piecewise linear atlas

For a lower requirement at one constant height, the chosen change of
coordinate is the same on every selected fibre. This controls limits
of pairs, including along a varying sequence of vertical parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

namespace Original

open RudinManifold RudinManifold.Req RudinManifold.Panel

/-- Abscissae whose lower pair at the indicated depths lies in the relation. -/
def pairs (F : Set (Space × Space)) (a b : I) :=
  {x : I | (incl true (x, a), incl true (x, b)) ∈ F}

private def task (u : ℕ → I) (hu : ¬ (closure (range u)).Countable) (v : I) : Req :=
  let d := fun n ↦ (u n, v)
  have hs : closure (range u) ⊆ trace true (range d) := by
    refine closure_minimal ?_ (trace_closed _ _)
    rintro _ ⟨n, rfl⟩
    exact subset_closure (show axis (u n) ∈ place true '' range d from
      ⟨d n, mem_range_self _, rfl⟩)
  ⟨(true, d, d), by simp, fun hc ↦ hu (hc.mono (subset_inter hs hs))⟩

private theorem copies (u : ℕ → I) (hu : ¬ (closure (range u)).Countable) (v : I) :
    ∃ k : ℕ → ℕ, Tendsto k atTop atTop ∧ Tendsto (u ∘ k) atTop (𝓝 (task u hu v).tag) ∧
      ∀ n y, run (sheet (some (task u hu v).tag)) (u (k n), y) =
        incl true (u (k n), changeHeight v y) := by
  let r := task u hu v
  obtain ⟨w, hw⟩ := linear_hits r
  have he (n) : ∃ i, (u i, v) = w.d n := by
    have hl : r.left = fun i ↦ (u i, v) := rfl
    have hr : r.right = fun i ↦ (u i, v) := rfl
    simpa only [mem_range, side, hl, hr, ite_self] using w.mem n
  choose k hk using he
  have heq : u ∘ k = fun n ↦ (w.d n).1 := funext fun n ↦ congrArg Prod.fst (hk n)
  have hi : Injective (u ∘ k) := heq.symm ▸ w.inc.injective
  refine ⟨k, (Injective.of_comp hi).nat_tendsto_atTop, heq.symm ▸ w.lim, fun n y ↦ ?_⟩
  have h₁ : ((chart r.tag).p (u (k n))).1 = true := by
    rw [show u (k n) = (w.d n).1 from congrArg Prod.fst (hk n)]
    exact (hw n).1
  have h₂ : ((chart r.tag).p (u (k n))).2 = changeHeight v := by
    have ht := (hw n).2.2 rfl
    rw [← hk n] at ht
    exact ht
  change run (sheet (some r.tag)) _ = _
  simp only [run, sheet, h₁, h₂]

variable {F : Set (Space × Space)}

private theorem limit (hF : IsClosed F) (u : ℕ → I) (hu : ¬ (closure (range u)).Countable)
    (v : I) {a b : ℕ → I} {s t : I} (ha : Tendsto a atTop (𝓝 s))
    (hb : Tendsto b atTop (𝓝 t))
    (hm : ∀ n, u n ∈ pairs F (changeHeight v (a n)) (changeHeight v (b n))) :
    (task u hu v).tag ∈ pairs F s t := by
  obtain ⟨k, hk, hx, he⟩ := copies u hu v
  let x := (task u hu v).tag
  let f := run (sheet (some x))
  have hf : Continuous f := continuous_run _
  have left : Tendsto (fun n ↦ f (u (k n), a (k n))) atTop (𝓝 (incl true (x, s))) := by
    rw [← run_anchor]
    exact (hf.tendsto _).comp (hx.prodMk_nhds (ha.comp hk))
  have right : Tendsto (fun n ↦ f (u (k n), b (k n))) atTop (𝓝 (incl true (x, t))) := by
    rw [← run_anchor]
    exact (hf.tendsto _).comp (hx.prodMk_nhds (hb.comp hk))
  refine hF.mem_of_tendsto (left.prodMk_nhds right) (Eventually.of_forall fun n ↦ ?_)
  change (run (sheet (some (task u hu v).tag)) _, run (sheet (some (task u hu v).tag)) _) ∈ F
  rw [he n, he n]
  exact hm _

/-- Inverting one prescribed piecewise linear change preserves
uncountability on every closed set of abscissae. -/
theorem pull (hF : IsClosed F) (v a b : I) {K : Set I} (hK : IsClosed K)
    (hc : (pairs F a b ∩ K).Countable) :
    (pairs F (changeHeight v a) (changeHeight v b) ∩ K).Countable := by
  let S := pairs F (changeHeight v a) (changeHeight v b) ∩ K
  by_contra h
  obtain ⟨Q, hq, hs, hd⟩ := TopologicalSpace.exists_countable_dense_subset S
  have hne : Q.Nonempty := by
    by_contra! he
    rw [he, closure_empty] at hd
    exact h (countable_empty.mono hd)
  obtain ⟨d, rfl⟩ := hq.exists_eq_range hne
  let u (x : S) (n : ℕ) : I := Nat.casesOn (motive := fun _ ↦ I) n x.val d
  have hu (x : S) : ¬ (closure (range (u x))).Countable := by
    refine fun ht ↦ h (ht.mono (hd.trans (closure_mono ?_)))
    rintro _ ⟨n, rfl⟩
    exact ⟨n + 1, rfl⟩
  have hm (x : S) (n) : u x n ∈ S := by
    cases n with
    | zero => exact x.property
    | succ n => exact hs (mem_range_self n)
  let r (x : S) := task (u x) (hu x) v
  have hr (x : S) : (r x).tag ∈ pairs F a b ∩ K := by
    refine ⟨limit hF _ _ _ tendsto_const_nhds tendsto_const_nhds (fun n ↦ (hm x n).1), ?_⟩
    obtain ⟨k, _, ht, _⟩ := copies (u x) (hu x) v
    exact hK.mem_of_tendsto ht (Eventually.of_forall fun n ↦ (hm x (k n)).2)
  have hi : Injective (fun x ↦ (r x).tag) :=
    fun x y he ↦ Subtype.ext (congrArg (fun q : Req ↦ (q.left 0).1) (tag_inj he))
  have : Countable ↥(pairs F a b ∩ K) := hc.to_subtype
  exact h (countable_coe_iff.mp (show Countable S from
    (show Injective (fun x ↦ (⟨_, hr x⟩ : ↥(pairs F a b ∩ K))) from
      fun _ _ he ↦ hi (congrArg Subtype.val he)).countable))

/-- If the closures of the sets of abscissae have an uncountable
common intersection, simultaneous limits still lie in the relation. -/
theorem diagonal_limit (hF : IsClosed F) (u : ℕ → I) (hu : ¬ (closure (range u)).Countable)
    {a b : ℕ → I} {s : I} (ha : Tendsto a atTop (𝓝 s))
    (hb : Tendsto b atTop (𝓝 s)) (hm : ∀ n, u n ∈ pairs F (a n) (b n)) :
    (F ∩ Set.diagonal Space).Nonempty := by
  have hmid (x : I) : changeHeight mid x = x := by
    change tilt mid x = x
    apply Subtype.ext
    unfold tilt
    split <;> simp only [mid] <;> ring
  have hh := limit hF u hu mid ha hb (fun n ↦ by rw [hmid, hmid]; exact hm n)
  exact ⟨_, hh, rfl⟩

end Original

end TopologyByExample.RudinDiagonal
