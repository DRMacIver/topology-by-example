/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Align
public import TopologyByExample.Theorems.LeafBundle005
public import Mathlib.Topology.DiscreteSubset

/-!
# Two first-countable Hausdorff refinements of a set of reals

The underlying ordinal set embeds in Cantor space. Adjoin the principal initial segments of
each orientation. Their mixed diagonal is closed discrete, while assignments of neighbourhoods
in either finite power always have comparable pairs in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Cardinal Order Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicPairs

local notation "Ω" => OmegaOne

theorem mk_omegaOne : #Ω = ℵ₁ := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
  rw [mk_toType, Ordinal.card_omega]

/-- A fixed injection of the countable ordinals into Cantor space. -/
def code : Ω ↪ (ℕ → Bool) := by
  have h : #Ω ≤ #(ℕ → Bool) := by
    rw [mk_omegaOne, mk_arrow, mk_bool, mk_nat, lift_uzero, lift_aleph0]
    exact aleph_one_le_continuum
  exact Classical.choice h

/-- The common second-countable topology. -/
@[instance_reducible] def coarse : TopologicalSpace Ω :=
  TopologicalSpace.induced code inferInstance

/-- The two copies of a set of reals, with opposite order refinements. -/
def Side (_ : Bool) : Type := Ω

namespace Side

variable {d : Bool}

/-- The point of one of the copies represented by a countable ordinal. -/
def point (d : Bool) (a : Ω) : Side d := a

/-- The countable ordinal representing a point. -/
def rank (x : Side d) : Ω := x

instance : TopologicalSpace (Side d) :=
  @OrderRefinement.topology Ω coarse (Lex.Rel d)

/-- Either copy has cardinality aleph one. -/
theorem cardinality (d : Bool) : #(Side d) = ℵ₁ := mk_omegaOne

private theorem continuous_code (d : Bool) : Continuous (fun x : Side d ↦ code (rank x)) := by
  rw [continuous_iff_le_induced]
  exact @OrderRefinement.topology_le Ω coarse (Lex.Rel d)

instance : T2Space (Side d) :=
  .of_injective_continuous (fun _ _ h ↦ code.injective h) (continuous_code d)

instance : FirstCountableTopology (Side d) where
  nhds_generated_countable x := by
    change (@nhds Ω (@OrderRefinement.topology Ω coarse (Lex.Rel d)) (rank x)).IsCountablyGenerated
    rw [@OrderRefinement.nhds_eq Ω coarse (Lex.Rel d) (Lex.refl d)
      (fun ⦃_ _ _⦄ h k ↦ Lex.trans d h k)]
    rw [coarse, nhds_induced]
    infer_instance

/-- The initial set of each point is open on its side. -/
theorem isOpen_initial (x : Side d) :
    IsOpen {y : Side d | Lex.Rel d (rank y) (rank x)} :=
  @OrderRefinement.isOpen_initial Ω coarse (Lex.Rel d) (rank x)

private def B : BinaryBasis (ℕ → Bool) :=
  Classical.choice (nonempty_binaryBasis _)

private theorem basis (x : Side d) (U : Set (Side d)) (hU : U ∈ 𝓝 x) :
    ∃ n, code (rank x) ∈ B.sets n ∧
      ∀ y : Side d, code (rank y) ∈ B.sets n → Lex.Rel d (rank y) (rank x) → y ∈ U := by
  obtain ⟨V, hV, hv⟩ :=
    @OrderRefinement.exists_nhds_trace Ω coarse (Lex.Rel d) (Lex.refl d)
      (fun ⦃_ _ _⦄ h k ↦ Lex.trans d h k) (rank x) U hU
  rw [coarse, nhds_induced] at hV
  obtain ⟨W, hW, hw⟩ := mem_comap.mp hV
  obtain ⟨Z, ⟨n, rfl⟩, hn, hZ⟩ := B.basis.mem_nhds_iff.mp hW
  exact ⟨n, hn, fun y hy hyr ↦ hv ⟨hw (hZ hy), hyr⟩⟩

variable {I : Type}

private theorem box (x : I → Side d) (U : Set (I → Side d)) (hU : U ∈ 𝓝 x) :
    ∃ n : I → ℕ, (∀ i, code (rank (x i)) ∈ B.sets (n i)) ∧
      ∀ y : I → Side d, (∀ i, code (rank (y i)) ∈ B.sets (n i)) →
       (∀ i, Lex.Rel d (rank (y i)) (rank (x i))) → y ∈ U := by
  rw [nhds_pi] at hU
  obtain ⟨_, V, hV, hv⟩ := Filter.mem_pi'.mp hU
  choose n hn h using fun i ↦ basis (x i) (V i) (hV i)
  exact ⟨n, hn, fun y hy hr ↦ hv fun i _ ↦ h i (y i) (hy i) (hr i)⟩

/-- An ω₁-indexed neighbourhood assignment in any finite power has both directed incidences. -/
theorem incidences [Finite I] (x : Ω → I → Side d) (U : Ω → Set (I → Side d))
    (hU : ∀ a, U a ∈ 𝓝 (x a)) :
    (∃ a b, a < b ∧ x a ∈ U b) ∧ (∃ a b, a < b ∧ x b ∈ U a) := by
  choose n hn h using fun a ↦ box (x a) (U a) (hU a)
  obtain ⟨s, _, hs, c, hc⟩ := stabilize Lex.uncountable_cof IsCofinal.univ n
  have hb {a b : Ω} (ha : a ∈ s) (hb : b ∈ s) (i : I) :
      code (rank (x a i)) ∈ B.sets (n b i) := by
    rw [hc b hb, ← hc a ha]
    exact hn a i
  constructor
  · obtain ⟨a, ha, b, hb', hab, hr⟩ :=
      Lex.compare_rows hs (fun a i ↦ rank (x a i)) d
    exact ⟨a, b, hab, h b (x a) (hb ha hb') hr⟩
  · obtain ⟨a, ha, b, hb', hab, hr⟩ :=
      Lex.compare_rows hs (fun a i ↦ rank (x a i)) (!d)
    refine ⟨a, b, hab, h a (x b) (hb hb' ha) fun i ↦ ?_⟩
    rcases hr i with h | h
    · exact .inl h.symm
    · cases d <;> exact .inr h

end Side

open Side

/-- The mixed diagonal. -/
def diagonal : Set (Side false × Side true) :=
  range fun a : Ω ↦ (point false a, point true a)

theorem cardinality_diagonal : #diagonal = ℵ₁ :=
  (mk_range_eq (fun a : Ω ↦ (point false a, point true a))
    (fun _ _ h ↦ congrArg Prod.fst h)).trans mk_omegaOne

theorem isClosed_diagonal : IsClosed diagonal := by
  have he : diagonal =
      {p : Side false × Side true | code (rank p.1) = code (rank p.2)} := by
    ext p
    constructor
    · rintro ⟨a, rfl⟩
      exact rfl
    · intro h
      exact ⟨rank p.1, Prod.ext rfl (code.injective h)⟩
  rw [he]
  exact isClosed_eq ((Side.continuous_code false).comp continuous_fst)
    ((Side.continuous_code true).comp continuous_snd)

theorem isDiscrete_diagonal : IsDiscrete diagonal := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨_, (isOpen_initial (point false a)).prod (isOpen_initial (point true a)), ?_⟩
  ext p
  constructor
  · rintro ⟨h, b, rfl⟩
    have hb : b = a := Lex.antisymm h.1 h.2
    exact congrArg (fun c ↦ (point false c, point true c)) hb
  · rintro rfl
    exact ⟨⟨Lex.refl _ _, Lex.refl _ _⟩, a, rfl⟩

end TopologyByExample.TodorcevicPairs
