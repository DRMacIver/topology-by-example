/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedFibreInclusions
public import TopologyByExample.Theorems.ClosedBoundedProjections

/-!
# Recovering parameters from compact sets

Consider all compact sets lying between two prescribed fibres.
Under one-sided continuity conditions and local bounds, restricting
the parameter to a closed set gives a closed family of compacta.
This allows a parameter, or any continuous function uniquely determined
by the compact set, to be recovered continuously. No continuity of the
choice of an intermediate compactum is required.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {A B : X → Set Y} {S : Set X}

/-- Nonempty compact sets lying between the two fibres at some parameter in a set. -/
def compactsBetween (A B : X → Set Y) (S : Set X) : Set (NonemptyCompacts Y) :=
  {K | ∃ x ∈ S, A x ⊆ K ∧ (K : Set Y) ⊆ B x}

/-- Compact sets with lower and upper fibre constraints form a closed family
over each closed parameter set, provided meeting a compact set bounds the parameters. -/
theorem isClosed_compactsBetween [T2Space Y] [CompactlyGeneratedSpace (NonemptyCompacts Y)]
    (ha : ∀ U : Set Y, IsOpen U → IsOpen {x | (A x ∩ U).Nonempty})
    (hb : IsClosed {p : X × Y | p.2 ∈ B p.1})
    (hp : ∀ L : Set Y, IsCompact L → ∃ P : Set X, IsCompact P ∧
      ∀ x, (B x ∩ L).Nonempty → x ∈ P) (hs : IsClosed S) :
    IsClosed (compactsBetween A B S) := by
  let R := {p : NonemptyCompacts Y × X | A p.2 ⊆ p.1 ∧ (p.1 : Set Y) ⊆ B p.2}
    ∩ Prod.snd ⁻¹' S
  have he : compactsBetween A B S = Prod.fst '' R := by
    ext K
    constructor
    · rintro ⟨x, hx, h⟩
      exact ⟨(K, x), ⟨h, hx⟩, rfl⟩
    rintro ⟨p, ⟨h, hs⟩, rfl⟩
    exact ⟨p.2, hs, h⟩
  rw [he]
  apply isClosed_fst_image_of_compact_bounds
    ((isClosed_setOf_compact_between ha hb).inter (hs.preimage continuous_snd))
  intro L hl
  obtain ⟨P, hk, hP⟩ := hp _ (NonemptyCompacts.isCompact_biUnion_coe_of_isCompact hl)
  refine ⟨P, hk, fun p h hL ↦ hP p.2 ?_⟩
  obtain ⟨y, hy⟩ := p.1.nonempty
  exact ⟨y, h.1.2 hy, mem_iUnion₂.mpr ⟨p.1, hL, hy⟩⟩

variable {Z ι : Type*} [TopologicalSpace Z] {φ : X → Z} {K : NonemptyCompacts Y}
  {x : X} {l : Filter ι} {f : ι → NonemptyCompacts Y} {p : ι → X}

/-- Recover a continuous function of the parameter whenever its value
is determined by the limiting compactum. -/
theorem tendsto_of_tendsto_compactsBetween
    (hc : ∀ S : Set X, IsClosed S → IsClosed (compactsBetween A B S))
    (hφ : Continuous φ) (hk : ∀ b, A b ⊆ K → (K : Set Y) ⊆ B b → φ b = φ x)
    (he : ∀ᶠ i in l, A (p i) ⊆ f i ∧ (f i : Set Y) ⊆ B (p i))
    (hf : Tendsto f l (𝓝 K)) : Tendsto (φ ∘ p) l (𝓝 (φ x)) := by
  refine tendsto_nhds.mpr fun U hU hx ↦ ?_
  have ho := (hc _ (hU.isClosed_compl.preimage hφ)).isOpen_compl
  have hm : K ∉ compactsBetween A B (φ ⁻¹' Uᶜ) := by
    rintro ⟨b, hb, ha, hs⟩
    exact hb ((hk b ha hs).symm ▸ hx)
  filter_upwards [he, hf.eventually (ho.mem_nhds hm)] with i hi hn
  exact not_not.mp fun h ↦ hn ⟨p i, h, hi⟩

/-- The inverse on the whole family is continuous if two sets of
constraints admitting the same compactum must give the same answer. -/
theorem exists_continuous_compactsBetween
    (hc : ∀ S : Set X, IsClosed S → IsClosed (compactsBetween A B S))
    (hφ : Continuous φ) (hu : ∀ a b, A a ⊆ B b → φ a = φ b) :
    ∃ F : compactsBetween A B univ → Z, Continuous F ∧
      ∀ K : compactsBetween A B univ, ∀ a, A a ⊆ K.val → (K.val : Set Y) ⊆ B a → F K = φ a := by
  choose p hp using (fun K : compactsBetween A B univ ↦
    show ∃ a, A a ⊆ K.val ∧ (K.val : Set Y) ⊆ B a from
      let ⟨a, _, h⟩ := K.property
      ⟨a, h⟩)
  refine ⟨φ ∘ p, continuous_iff_continuousAt.mpr fun K ↦ ?_,
    fun K a _ h ↦ hu _ _ ((hp K).1.trans h)⟩
  exact tendsto_of_tendsto_compactsBetween (f := Subtype.val) (x := p K) hc hφ
    (fun b h _ ↦ hu _ _ (h.trans (hp K).2)) (Eventually.of_forall hp)
    (continuous_subtypeVal.tendsto K)

/-- A continuous choice of intermediate compact sets is an embedding
whenever a function recovered from them embeds the chosen parameters. -/
theorem isEmbedding_of_compactsBetween {P : Type*} [TopologicalSpace P]
    (hc : ∀ S : Set X, IsClosed S → IsClosed (compactsBetween A B S))
    (hφ : Continuous φ) (hu : ∀ a b, A a ⊆ B b → φ a = φ b)
    {e : P → X} (he : IsEmbedding (φ ∘ e)) {g : P → NonemptyCompacts Y}
    (hg : Continuous g) (hm : ∀ x, A (e x) ⊆ g x ∧ (g x : Set Y) ⊆ B (e x)) :
    IsEmbedding g := by
  refine ⟨isInducing_iff_nhds.mpr fun b ↦ le_antisymm
    (hg.tendsto b).le_comap ?_, fun a b h ↦ ?_⟩
  · apply tendsto_id'.mp
    apply he.tendsto_nhds_iff.mpr
    exact tendsto_of_tendsto_compactsBetween (p := e) (f := g) (x := e b) hc hφ
      (fun a ha _ ↦ hu _ _ (ha.trans (hm b).2)) (Eventually.of_forall hm) tendsto_comap
  apply he.injective
  exact hu _ _ ((hm a).1.trans (h.symm ▸ (hm b).2))

end TopologyByExample
