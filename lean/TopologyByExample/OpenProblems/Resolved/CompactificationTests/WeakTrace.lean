/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle023

/-!
# Traces of ultrafilter neighbourhoods in a compactification

Adjoin just one free ultrafilter to the principal ultrafilters. In every
Hausdorff compactification, the original sequence remains isolated and
dense, and the neighbourhoods of the extra point cut out the ultrafilter.
If it is a weak P-point, a neighbourhood can also avoid any prescribed
countable set of other remainder points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactificationTests

/-- The principal ultrafilters and one more point. -/
def domain (p : StoneCechRemainder) : Set (Ultrafilter ℕ) :=
  insert p.val (range (pure : ℕ → Ultrafilter ℕ))

theorem countable_domain (p : StoneCechRemainder) : Countable (domain p) :=
  ((countable_range _).insert _).to_subtype

variable {K : Type} [TopologicalSpace K] {p : StoneCechRemainder} {e : ℕ → K} {a : K}

/-- Data retained by an embedding with dense image. -/
structure Trace (p : StoneCechRemainder) (e : ℕ → K) (a : K) : Prop where
  inj : Injective e
  dense : DenseRange e
  isolated : ∀ n, IsOpen ({e n} : Set K)
  tends : Tendsto e p.val (𝓝 a)
  lift : ∀ A ∈ p.val, ∃ V : Set K, IsOpen V ∧ a ∈ V ∧ e ⁻¹' V ⊆ A

theorem trace_of_embedding [T1Space K] {ι : domain p → K}
    (hi : IsEmbedding ι) (hd : Dense (range ι)) : ∃ e : ℕ → K, ∃ a, Trace p e a := by
  let u : ℕ → domain p := fun n ↦ ⟨pure n, Or.inr ⟨n, rfl⟩⟩
  let v : domain p := ⟨p.val, Or.inl rfl⟩
  let e := ι ∘ u
  have ht : Tendsto e p.val (𝓝 (ι v)) := by
    have ht : Tendsto u p.val (𝓝 v) := tendsto_subtype_rng.mpr p.val.tendsto_pure_self
    exact (hi.continuous.tendsto v).comp ht
  have hde : DenseRange e := by
    have h : range ι ⊆ closure (range e) := by
      rintro _ ⟨⟨q, hq⟩, rfl⟩
      rcases hq with h | ⟨n, rfl⟩
      · subst q
        exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)
      · exact subset_closure (mem_range_self (f := e) n)
    exact fun x ↦ closure_minimal h isClosed_closure (hd x)
  have H (A : Set ℕ) : ∃ V : Set K, IsOpen V ∧ ∀ x : domain p, ι x ∈ V ↔ A ∈ x.val := by
    have ho : IsOpen {x : domain p | A ∈ x.val} :=
      (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal
    obtain ⟨V, hV, he⟩ := hi.isInducing.isOpen_iff.mp ho
    exact ⟨V, hV, fun x ↦ Set.ext_iff.mp he x⟩
  refine ⟨e, ι v, hi.injective.comp (fun i j h ↦
    Ultrafilter.pure_injective (congrArg Subtype.val h)), hde, ?_, ht, ?_⟩
  · intro n
    obtain ⟨V, hV, h⟩ := H {n}
    have hm (j : ℕ) : e j ∈ V ↔ j = n := (h (u j)).trans (Ultrafilter.mem_pure)
    have hsub : V ⊆ {e n} := by
      intro x hx
      by_contra hn
      obtain ⟨j, hj, hne⟩ := hde.exists_mem_open (hV.sdiff isClosed_singleton)
        ⟨x, hx, hn⟩
      exact hne (congrArg e ((hm j).mp hj))
    rwa [← Subset.antisymm hsub (singleton_subset_iff.mpr ((hm n).mpr rfl))]
  · intro A hA
    obtain ⟨V, hV, h⟩ := H A
    exact ⟨V, hV, (h v).mpr hA, fun j hj ↦ Ultrafilter.mem_pure.mp ((h (u j)).mp hj)⟩

theorem lift_limit [T2Space K] (hd : DenseRange e) {q : K} (hq : q ∉ range e) :
    ∃ r : StoneCechRemainder, Tendsto e r.val (𝓝 q) := by
  have : NeBot (comap e (𝓝 q)) := comap_neBot fun s hs ↦ by
    obtain ⟨_, hy, i, rfl⟩ := mem_closure_iff_nhds.mp (hd q) s hs
    exact ⟨i, hy⟩
  let u := Ultrafilter.of (comap e (𝓝 q))
  have ht : Tendsto e u (𝓝 q) := tendsto_comap.mono_left (Ultrafilter.of_le _)
  refine ⟨⟨u, ?_⟩, ht⟩
  rintro ⟨n, hn⟩
  rw [← hn] at ht
  exact hq ⟨n, tendsto_nhds_unique (tendsto_pure_nhds e n) ht⟩

theorem Trace.avoid [T2Space K] (h : Trace p e a) (hp : SpecialPoints.IsWeakPPoint p)
    {Q : Set K} (hq : Q.Countable) {S : Set ℕ} (hs : S ∈ p.val) :
    ∃ V : Set K, IsOpen V ∧ a ∈ V ∧ e ⁻¹' V ⊆ S ∧ ∀ q ∈ Q, q ∉ range e → q ≠ a → q ∉ V := by
  let D := Q \ insert a (range e)
  have : Countable D := (hq.mono sdiff_subset).to_subtype
  choose r hr using fun q : D ↦ lift_limit h.dense (q := q.val)
    (fun h ↦ q.property.2 (Or.inr h))
  have hne : p ∉ range r := by
    rintro ⟨q, he⟩
    have ht := hr q
    rw [he] at ht
    exact q.property.2 (Or.inl (tendsto_nhds_unique ht h.tends))
  have hcl := hp (range r) (countable_range _) hne
  obtain ⟨_, ⟨A, rfl⟩, hA, hsub⟩ := StoneCechRemainder.isTopologicalBasis_basic.mem_nhds_iff.mp
    (isClosed_closure.isOpen_compl.mem_nhds hcl)
  obtain ⟨V, hV, ha, hVS⟩ := h.lift (A ∩ S) (inter_mem hA hs)
  refine ⟨V, hV, ha, hVS.trans inter_subset_right, fun q hq he hne hqV ↦ ?_⟩
  let x : D := ⟨q, hq, fun h ↦ h.elim hne he⟩
  have hm : A ∈ (r x).val := mem_of_superset ((hr x) (hV.mem_nhds hqV))
    (hVS.trans inter_subset_left)
  exact hsub hm (subset_closure (mem_range_self x))

end TopologyByExample.OpenProblems.Resolved.CompactificationTests
