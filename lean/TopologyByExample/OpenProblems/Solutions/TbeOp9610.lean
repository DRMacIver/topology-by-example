/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.OmegaOne

/-!
# A homogeneous sequentially compact space containing `βℕ` (TBE-OP-9610)

Let `I` be the group of finitely supported functions `ω₁ → ℤ`, with the strict relation
`a ≺ b` if `a β < b β` at some `β` above which `a` and `b` agree. Every countable subset of `I`
has a strict `≺`-lower bound (a negative unit vector beyond all supports). Let `F = 2 ^ 𝒫(ℕ)` be
the Cantor cube. The space is `I × F`, where a set `U` is open if, for each of its points `(i, x)`,
it contains `{i} × V` for a neighbourhood `V` of `x` in `F`, and every point `(j, y)` with
`i ≺ j`.

* Translations in `I` combined with translations of the Boolean group `F` are homeomorphisms and
  act transitively: the space is homogeneous.
* Any sequence converges to every point `(l, y)` where `l` is a strict lower bound of its
  indices: the space is sequentially compact.
* The fibre over `0` is embedded, and `βℕ` embeds in `F` by sending an ultrafilter to its
  indicator function on `𝒫(ℕ)`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9610

/-- The index group: finitely supported integer functions on `ω₁`. -/
abbrev I : Type := OmegaOne →₀ ℤ

/-- The fibre: the Cantor cube `2 ^ 𝒫(ℕ)`. -/
abbrev F : Type := Set ℕ → Bool

/-- The strict lexicographic relation on `I`, read from the top coordinate down. -/
def LexLt (a b : I) : Prop := ∃ β, a β < b β ∧ ∀ γ, β < γ → a γ = b γ

/-- `LexLt` is irreflexive. -/
theorem lexLtIrrefl (a : I) : ¬ LexLt a a := fun ⟨_, h, _⟩ => lt_irrefl _ h

/-- `LexLt` is transitive. -/
theorem lexLtTrans {a b c : I} (h1 : LexLt a b) (h2 : LexLt b c) : LexLt a c := by
  obtain ⟨β1, h1l, h1e⟩ := h1
  obtain ⟨β2, h2l, h2e⟩ := h2
  rcases lt_trichotomy β1 β2 with h | rfl | h
  · refine ⟨β2, ?_, fun γ hγ => (h1e γ (h.trans hγ)).trans (h2e γ hγ)⟩
    rw [h1e β2 h]
    exact h2l
  · exact ⟨β1, h1l.trans h2l, fun γ hγ => (h1e γ hγ).trans (h2e γ hγ)⟩
  · refine ⟨β1, ?_, fun γ hγ => (h1e γ hγ).trans (h2e γ (h.trans hγ))⟩
    rw [← h2e β1 h]
    exact h1l

/-- `LexLt` is translation invariant. -/
theorem lexLtAdd {a b : I} (c : I) (h : LexLt a b) : LexLt (a + c) (b + c) := by
  obtain ⟨β, hl, he⟩ := h
  refine ⟨β, ?_, fun γ hγ => ?_⟩
  · simp only [Finsupp.coe_add, Pi.add_apply]
    linarith
  · simp only [Finsupp.coe_add, Pi.add_apply, he γ hγ]

/-- Every countable subset of `I` has a strict lower bound. -/
theorem existsLowerBound {C : Set I} (hC : C.Countable) : ∃ l : I, ∀ c ∈ C, LexLt l c := by
  have hB : (⋃ c ∈ C, (c.support : Set OmegaOne)).Countable :=
    hC.biUnion fun c _ => (c.support.finite_toSet).countable
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hB
  obtain ⟨β, hβ⟩ := exists_gt b
  have hzero : ∀ c ∈ C, ∀ γ, β ≤ γ → c γ = 0 := by
    intro c hc γ hγ
    by_contra hne
    have := hb (mem_biUnion hc (Finsupp.mem_support_iff.2 hne))
    exact absurd (hβ.trans_le hγ) (not_lt.2 this)
  refine ⟨Finsupp.single β (-1), fun c hc => ⟨β, ?_, fun γ hγ => ?_⟩⟩
  · rw [hzero c hc β le_rfl]
    simp
  · rw [hzero c hc γ hγ.le, Finsupp.single_eq_of_ne hγ.ne']

/-- The underlying set of the witness. -/
def Space : Type := I × F

/-- The topology of the witness. -/
@[instance_reducible]
def topology : TopologicalSpace Space where
  IsOpen U := ∀ (i : I) (x : F), ((i, x) : Space) ∈ U →
    (∀ᶠ y in 𝓝 x, ((i, y) : Space) ∈ U) ∧ ∀ (j : I) (y : F), LexLt i j → ((j, y) : Space) ∈ U
  isOpen_univ := fun _ _ _ => ⟨Eventually.of_forall fun _ => mem_univ _, fun _ _ _ => mem_univ _⟩
  isOpen_inter := fun U V hU hV i x hx =>
    ⟨(hU i x hx.1).1.and (hV i x hx.2).1,
      fun j y h => ⟨(hU i x hx.1).2 j y h, (hV i x hx.2).2 j y h⟩⟩
  isOpen_sUnion := by
    rintro S hS i x ⟨U, hUS, hxU⟩
    exact ⟨(hS U hUS i x hxU).1.mono fun y hy => ⟨U, hUS, hy⟩,
      fun j y h => ⟨U, hUS, (hS U hUS i x hxU).2 j y h⟩⟩

attribute [local instance] topology

/-- Translation of the Boolean group `F`. -/
def flip (d : F) (z : F) : F := fun s => xor (z s) (d s)

/-- Translations of `F` are continuous. -/
theorem continuousFlip (d : F) : Continuous (flip d) :=
  continuous_pi fun s => (continuous_of_discreteTopology (f := fun b : Bool => xor b (d s))).comp
    (continuous_apply s)

/-- A translation in both coordinates. -/
noncomputable def shift (c : I) (d : F) (p : Space) : Space :=
  ((p : I × F).1 + c, flip d (p : I × F).2)

/-- Translations are continuous. -/
theorem continuousShift (c : I) (d : F) : Continuous (shift c d) := by
  rw [continuous_def]
  intro U hU i x hx
  obtain ⟨h1, h2⟩ := hU (i + c) (flip d x) hx
  refine ⟨((continuousFlip d).tendsto x).eventually h1, fun j y h => ?_⟩
  exact h2 (j + c) (flip d y) (lexLtAdd c h)

/-- The witness is homogeneous. -/
theorem homogeneous : HomogeneousSpace Space := by
  refine ⟨fun p q => ?_⟩
  let c : I := (q : I × F).1 - (p : I × F).1
  let d : F := flip (p : I × F).2 (q : I × F).2
  have hinv : ∀ r : Space, shift (-c) d (shift c d r) = r := by
    intro r
    change ((r : I × F).1 + c + -c, flip d (flip d (r : I × F).2)) = r
    refine Prod.ext (by simp) (funext fun s => ?_)
    simp [flip]
  have hinv' : ∀ r : Space, shift c d (shift (-c) d r) = r := by
    intro r
    change ((r : I × F).1 + -c + c, flip d (flip d (r : I × F).2)) = r
    refine Prod.ext (by simp) (funext fun s => ?_)
    simp [flip]
  refine ⟨⟨⟨shift c d, shift (-c) d, hinv, hinv'⟩, continuousShift c d, continuousShift (-c) d⟩,
    ?_⟩
  change ((p : I × F).1 + c, flip d (p : I × F).2) = q
  refine Prod.ext (by simp [c]) (funext fun s => ?_)
  simp only [d, flip]
  cases (p : I × F).2 s <;> cases (q : I × F).2 s <;> rfl

/-- The witness is sequentially compact: every sequence converges to every point over a strict
lower bound of its indices. -/
theorem seqCompact : SeqCompactSpace Space := by
  refine ⟨fun u _ => ?_⟩
  obtain ⟨l, hl⟩ := existsLowerBound (countable_range fun n => (u n : I × F).1)
  refine ⟨(show Space from (l, fun _ => false)), mem_univ _, id, strictMono_id, ?_⟩
  rw [tendsto_nhds]
  intro U hU hlU
  refine Eventually.of_forall fun n => ?_
  have := (hU l _ hlU).2 (u n : I × F).1 (u n : I × F).2 (hl _ ⟨n, rfl⟩)
  exact this

/-- The inclusion of the fibre over `0`. -/
def incl (y : F) : Space := ((0 : I), y)

/-- The inclusion of the fibre over `0` is an embedding. -/
theorem isEmbeddingIncl : IsEmbedding incl := by
  refine ⟨?_, fun y z h => congrArg Prod.snd (h : ((0 : I), y) = ((0 : I), z))⟩
  rw [isInducing_iff]
  ext V
  rw [isOpen_induced_iff]
  constructor
  · intro hV
    refine ⟨{p | ((p : I × F).1 = 0 ∧ (p : I × F).2 ∈ V) ∨ LexLt 0 (p : I × F).1}, ?_, ?_⟩
    · intro i x hx
      rcases hx with ⟨hi, hxV⟩ | hi
      · have hxV' : x ∈ V := hxV
        refine ⟨Filter.mem_of_superset (hV.mem_nhds hxV') fun y hy => Or.inl ⟨hi, hy⟩,
          fun j y h => Or.inr ?_⟩
        change i = 0 at hi
        subst hi
        exact h
      · exact ⟨Eventually.of_forall fun y => Or.inr hi, fun j y h => Or.inr (lexLtTrans hi h)⟩
    · ext y
      change ((0 : I) = 0 ∧ y ∈ V) ∨ LexLt 0 0 ↔ y ∈ V
      simp [lexLtIrrefl]
  · rintro ⟨U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro y hy
    exact (hU 0 y hy).1

open Classical in
/-- `βℕ` embeds in the Cantor cube `2 ^ 𝒫(ℕ)` by indicator functions. -/
theorem isEmbeddingIndicator :
    IsEmbedding (fun (u : Ultrafilter ℕ) (A : Set ℕ) ↦ decide (A ∈ u)) := by
  refine (Continuous.isClosedEmbedding (continuous_pi fun A ↦ ?_) fun u v h ↦ ?_).isEmbedding
  · refine continuous_discrete_rng.2 fun b ↦ ?_
    cases b
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {false} = {u | Aᶜ ∈ u} := by
        ext u
        simp [Ultrafilter.compl_mem_iff_notMem]
      rw [this]
      exact ultrafilter_isOpen_basic _
    · have : (fun u : Ultrafilter ℕ ↦ decide (A ∈ u)) ⁻¹' {true} = {u | A ∈ u} := by
        ext u
        simp
      rw [this]
      exact ultrafilter_isOpen_basic _
  · refine Ultrafilter.ext fun A ↦ ?_
    simpa using congrFun h A

/-- The witness contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space :=
  ⟨⟨_, isEmbeddingIncl.comp isEmbeddingIndicator⟩⟩

/-- TBE-OP-9610 has a positive answer. -/
theorem curated100Frontier9610 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9610 :=
  ⟨Space, topology, containsBetaNat, homogeneous, seqCompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9610
