/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Analysis.Real.Cardinality

/-!
# Three-point covers of graphs in compactified discrete squares

A function graph on a set of size at most continuum has a second-countably parametrized
three-point cover after adjoining a point at infinity to each factor. Countable ordinal
initial segments decompose the whole square of a set of size ℵ₁ into countably many such
graphs and transposed graphs.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3468

private structure Part (X : Type) [TopologicalSpace X] where
  M : Type
  t : TopologicalSpace M
  sc : @SecondCountableTopology M t
  val : M → Set X
  finite : ∀ m, (val m).Finite
  small : ∀ m, (val m).ncard ≤ 3
  usc : ∀ U, IsOpen U → @IsOpen M t {m | val m ⊆ U}

private def Part.map {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (p : Part X) (f : X → Y) (hf : Continuous f) : Part Y where
  M := p.M
  t := p.t
  sc := p.sc
  val m := f '' p.val m
  finite m := (p.finite m).image _
  small m := (ncard_image_le (p.finite m)).trans (p.small m)
  usc U hU := by
    simpa only [image_subset_iff] using p.usc (f ⁻¹' U) (hU.preimage hf)

private theorem assemble {X ι : Type} [TopologicalSpace X] [Countable ι]
    (p : ι → Part X) (hc : ∀ x, ∃ i m, x ∈ (p i).val m) : IsLSigmaLeFin X 3 := by
  let T (i : ι) : TopologicalSpace (p i).M := (p i).t
  have hs (i : ι) : SecondCountableTopology (p i).M := (p i).sc
  let Φ (m : (Σ i, (p i).M)) := (p m.1).val m.2
  refine ⟨_, inferInstance, inferInstance, Φ, iUnion_eq_univ_iff.2 ?_,
    fun m => ⟨((p m.1).finite m.2).isCompact, (p m.1).finite m.2, (p m.1).small m.2⟩,
    fun U hU => isOpen_sigma_iff.2 (fun i => (p i).usc U hU)⟩
  intro x
  obtain ⟨i, m, hm⟩ := hc x
  exact ⟨⟨i, m⟩, hm⟩

private theorem avoids_exceptions {M α : Type} [TopologicalSpace M] {f : M → α}
    {code : α → ℝ} (hi : Injective code) (hc : Continuous (code ∘ f))
    {s : Set α} (hs : s ∈ cofinite) (m : M) :
    ∀ᶠ q in 𝓝 m, f q = f m ∨ f q ∈ s := by
  classical
  let S := sᶜ \ {f m}
  have hS := ((mem_cofinite.1 hs).subset (show S ⊆ sᶜ from sdiff_subset)).image code
  have hm : code (f m) ∈ (code '' S)ᶜ := by
    rintro ⟨a, ha, he⟩
    exact ha.2 (hi he)
  filter_upwards [hc.continuousAt.preimage_mem_nhds (hS.isClosed.isOpen_compl.mem_nhds hm)]
    with q hq
  by_contra! hn
  exact hq ⟨f q, ⟨hn.2, hn.1⟩, rfl⟩

private def triple {α X : Type} (e : α → X) (z : X) (g : α → α) (a : α) : Set (X × X) :=
  {(e a, e (g a)), (z, e (g a)), (z, z)}

private noncomputable def graphPart {α X : Type} [TopologicalSpace X] (e : α → X) (z : X)
    (hz : Tendsto e cofinite (𝓝 z)) (u : α ↪ ℝ) (g : α → α) : Part (X × X) := by
  classical
  let code (a : α) : ℝ × ℝ := (u a, u (g a))
  let t := TopologicalSpace.induced code inferInstance
  letI : TopologicalSpace α := t
  have hcode : Continuous code := continuous_induced_dom
  refine ⟨α, t, secondCountableTopology_induced _ _ _, triple e z g, ?_, ?_, ?_⟩
  · intro a
    unfold triple
    exact toFinite _
  · intro a
    unfold triple
    grw [ncard_insert_le, ncard_insert_le, ncard_singleton]
  intro U hU
  apply isOpen_iff_mem_nhds.2
  intro a ha
  change triple e z g a ⊆ U at ha
  have hzz := ha (show (z, z) ∈ triple e z g a from Or.inr (Or.inr rfl))
  have hzb := ha (show (z, e (g a)) ∈ triple e z g a from Or.inr (Or.inl rfl))
  obtain ⟨A, B, hA, hB, haA, hbB, hAB⟩ := isOpen_prod_iff.1 hU _ _ hzz
  obtain ⟨C, D, hC, _, haC, hbD, hCD⟩ := isOpen_prod_iff.1 hU _ _ hzb
  have h₁ := avoids_exceptions (f := id) u.injective (continuous_fst.comp hcode)
    (hz ((hA.inter hC).mem_nhds ⟨haA, haC⟩)) a
  have h₂ := avoids_exceptions (f := g) u.injective (continuous_snd.comp hcode)
    (hz (hB.mem_nhds hbB)) a
  filter_upwards [h₁, h₂] with q hq hq'
  change q = a ∨ e q ∈ A ∩ C at hq
  rcases hq with rfl | hq
  · exact ha
  · rcases hq' with h | h
    · rintro _ (rfl | rfl | rfl)
      · exact hCD ⟨hq.2, h ▸ hbD⟩
      · exact h ▸ hzb
      · exact hzz
    · rintro _ (rfl | rfl | rfl)
      · exact hAB ⟨hq.1, h⟩
      · exact hAB ⟨haA, h⟩
      · exact hzz

private theorem graph_enumeration {α : Type} (ha : #α = ℵ₁) :
    ∃ f : ℕ → α → α, ∀ a b : α, (∃ n, f n a = b) ∨ ∃ n, f n b = a := by
  classical
  have hw : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.1 (ha.trans hw.symm)
  let f : ℕ → α → α
    | 0, x => x
    | n + 1, x => e.symm (OmegaOne.enumIio (e x) n)
  refine ⟨f, fun a b => ?_⟩
  rcases lt_trichotomy (e a) (e b) with h | h | h
  · obtain ⟨n, hn⟩ := OmegaOne.exists_enumIio_eq h
    exact Or.inr ⟨n + 1, by simp [f, hn]⟩
  · exact Or.inl ⟨0, e.injective h⟩
  · obtain ⟨n, hn⟩ := OmegaOne.exists_enumIio_eq h
    exact Or.inl ⟨n + 1, by simp [f, hn]⟩

/-- Suppose the points of a space can be listed as ℵ₁ points converging along the
cofinite filter to a single point, together with that point and countably many others.
Then its square has finite-valued Lindelöf Σ degree at most three. -/
theorem square_cover_of_cofinite {X α : Type} [TopologicalSpace X] (ha : #α = ℵ₁)
    (e : α → X) (z : X) (hz : Tendsto e cofinite (𝓝 z)) (d : ℕ → X)
    (hd : ∀ x, x = z ∨ x ∈ range e ∨ x ∈ range d) : IsLSigmaLeFin (X × X) 3 := by
  classical
  obtain ⟨f, hf⟩ := graph_enumeration ha
  have hle : #α ≤ #ℝ := by simp [ha]
  obtain ⟨u⟩ := (le_def _ _).1 hle
  have hne : Nonempty α := by
    by_contra! h
    have := mk_eq_zero_iff.2 h
    rw [ha] at this
    exact (aleph_pos 1).ne' this
  let g (n : Option ℕ) : X → X := n.elim id (fun k _ => d k)
  have hg (n) : Continuous (g n) := by
    cases n <;> first | exact continuous_id | exact continuous_const
  let swap (b : Bool) : X × X → X × X := if b then Prod.swap else id
  have hswap (b) : Continuous (swap b) := by
    cases b <;> first | exact continuous_id | exact continuous_swap
  let p (o : ℕ × Bool × Option ℕ × Option ℕ) : Part (X × X) :=
    (graphPart e z hz u (f o.1)).map (Prod.map (g o.2.2.1) (g o.2.2.2) ∘ swap o.2.1)
      (((hg _).prodMap (hg _)).comp (hswap _))
  apply assemble p
  rintro ⟨x, y⟩
  let D := insert z (range e)
  have cover (v : X) : ∃ i a, a ∈ D ∧ g i a = v := by
    rcases hd v with rfl | h | ⟨k, rfl⟩
    · exact ⟨none, v, Or.inl rfl, rfl⟩
    · exact ⟨none, v, Or.inr h, rfl⟩
    · exact ⟨some k, z, Or.inl rfl, rfl⟩
  obtain ⟨i, a, ha', rfl⟩ := cover x
  obtain ⟨j, b, hb', rfl⟩ := cover y
  have zip (a b : X) (ha' : a ∈ D) (hb' : b ∈ D) :
      ∃ n c t, (a, b) ∈ swap c '' triple e z (f n) t := by
    rcases ha' with rfl | ⟨a, rfl⟩ <;> rcases hb' with rfl | ⟨b, rfl⟩
    · exact ⟨0, false, hne.some, _, Or.inr (Or.inr rfl), rfl⟩
    · rcases hf b b with ⟨n, hn⟩ | ⟨n, hn⟩ <;>
        exact ⟨n, false, b, _, Or.inr (Or.inl rfl), by simp [swap, hn]⟩
    · rcases hf a a with ⟨n, hn⟩ | ⟨n, hn⟩ <;>
        exact ⟨n, true, a, _, Or.inr (Or.inl rfl), by simp [swap, hn]⟩
    · rcases hf a b with ⟨n, hn⟩ | ⟨n, hn⟩
      · exact ⟨n, false, a, _, Or.inl rfl, by simp [swap, hn]⟩
      · exact ⟨n, true, b, _, Or.inl rfl, by simp [swap, hn]⟩
  obtain ⟨n, c, t, v, hv, he⟩ := zip a b ha' hb'
  exact ⟨(n, c, i, j), t, v, hv, congrArg (Prod.map (g i) (g j)) he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3468
