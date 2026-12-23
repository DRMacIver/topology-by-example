/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EndTree
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Topology.Compactness.SigmaCompact
import TopologyByExample.Spaces.LiphamRefinedWitnesses
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Data.Nat.Bitwise

/-!
# Finer topologies on closed subsets of the Cantor set

We describe spaces with a continuous injective map onto a closed subset of the Cantor set: countable
spaces with one point that is not isolated, a first countable topology on the product of the Cantor
set and a convergent sequence, the Cantor set with a dense countable subset that is made closed and
discrete, and the topological sum of such a countable set and its complement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace EndTree

/-- The Cantor set is uncountable. -/
instance : Uncountable Cantor := by
  rw [← not_countable_iff, ← Cardinal.mk_le_aleph0_iff, not_le]
  have : Cardinal.mk Cantor = Cardinal.continuum := by simp
  rw [this]
  exact Cardinal.aleph0_lt_continuum

/-- A continuous injective map onto a closed subset of the Cantor set. -/
class IsEnds {Y : Type*} [TopologicalSpace Y] (i : Y → Cantor) : Prop where
  /-- The map is continuous. -/
  continuous : Continuous i
  /-- The map is injective. -/
  injective : Function.Injective i
  /-- The range is closed. -/
  isClosed_range : IsClosed (range i)

/-- The alternating sequence of two sequences. -/
def pair (z : Cantor × Cantor) : Cantor := fun n ↦ if n % 2 = 0 then z.1 (n / 2) else z.2 (n / 2)

/-- Alternating sequences give an embedding of the square of the Cantor set. -/
theorem isClosedEmbedding_pair : IsClosedEmbedding pair := by
  refine Continuous.isClosedEmbedding (continuous_pi fun n ↦ ?_) fun z w h ↦ ?_
  · unfold pair
    split_ifs <;> fun_prop
  · refine Prod.ext (funext fun n ↦ ?_) (funext fun n ↦ ?_)
    · have := congrFun h (2 * n)
      simpa [pair] using this
    · have := congrFun h (2 * n + 1)
      have h1 : (2 * n + 1) / 2 = n := by omega
      simpa [pair, h1] using this

/-- Adding a fixed sequence keeps the range closed. -/
theorem isClosed_range_pair {W : Type*} {l : W → Cantor} (hl : IsClosed (range l)) (c : Cantor) :
    IsClosed (range fun w ↦ pair (c, l w)) := by
  have : (range fun w ↦ pair (c, l w)) = pair '' ({c} ×ˢ range l) := by
    ext z
    simp [eq_comm]
  rw [this]
  exact isClosedEmbedding_pair.isClosedMap _ (isClosed_singleton.prod hl)

/-- The sum of two maps, with the values distinguished by the first digit. -/
def sumMap {Y Z : Type*} (i : Y → Cantor) (k : Z → Cantor) : Y ⊕ Z → Cantor :=
  Sum.elim (fun y ↦ pair (fun _ ↦ false, i y)) fun z ↦ pair (fun _ ↦ true, k z)

/-- Topological sums of two spaces with maps onto closed subsets of the Cantor set. -/
theorem IsEnds.sum {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] {i : Y → Cantor}
    {k : Z → Cantor} (hi : IsEnds i) (hk : IsEnds k) : IsEnds (sumMap i k) where
  continuous := (isClosedEmbedding_pair.continuous.comp (continuous_const.prodMk hi.continuous)
    ).sumElim (isClosedEmbedding_pair.continuous.comp (continuous_const.prodMk hk.continuous))
  injective := by
    rintro (y | y) (z | z) h
    · exact congrArg _ (hi.injective (congrArg Prod.snd (isClosedEmbedding_pair.injective h)))
    · exact absurd (congrFun (congrArg Prod.fst (isClosedEmbedding_pair.injective h)) 0)
        Bool.false_ne_true
    · exact absurd (congrFun (congrArg Prod.fst (isClosedEmbedding_pair.injective h)) 0).symm
        Bool.false_ne_true
    · exact congrArg _ (hk.injective (congrArg Prod.snd (isClosedEmbedding_pair.injective h)))
  isClosed_range := by
    rw [sumMap, Sum.elim_range]
    exact (isClosed_range_pair hi.isClosed_range _).union (isClosed_range_pair hk.isClosed_range _)

section Point

/-- The natural numbers as isolated points, with one more point whose punctured neighbourhoods are
the elements of a filter. -/
def Pt (_F : Filter ℕ) : Type := Option ℕ

variable {F : Filter ℕ}

/-- The natural numbers are isolated. -/
instance : TopologicalSpace (Pt F) := nhdsAdjoint (none : Option ℕ) (map some F)

/-- The space is countable. -/
instance : Countable (Pt F) := inferInstanceAs (Countable (Option ℕ))

/-- The space is infinite. -/
instance : Infinite (Pt F) := inferInstanceAs (Infinite (Option ℕ))

/-- The point that need not be isolated. -/
def Pt.infty : Pt F := none

/-- The isolated points. -/
def Pt.of (n : ℕ) : Pt F := some n

/-- The neighbourhoods of the additional point. -/
theorem Pt.nhds_infty : 𝓝 (Pt.infty : Pt F) = pure Pt.infty ⊔ map Pt.of F :=
  nhds_nhdsAdjoint_same _ _

/-- The other points are isolated. -/
theorem Pt.nhds_of (n : ℕ) : 𝓝 (Pt.of n : Pt F) = pure (Pt.of n) :=
  nhds_nhdsAdjoint_of_ne _ (Option.some_ne_none n)

/-- The point at infinity is sent to the zero sequence, and the number `n` to the sequence whose
only nonzero digit has the index `n`. -/
def mark (F : Filter ℕ) : Pt F → Cantor
  | none => fun _ ↦ false
  | some n => fun m ↦ decide (m = n)

/-- The map is an injection onto a closed set. -/
theorem isEnds_mark (hF : F ≤ cofinite) : IsEnds (mark F) where
  continuous := by
    refine continuous_iff_continuousAt.2 fun p ↦ ?_
    cases p with
    | none =>
      change Tendsto (mark F) (𝓝 (Pt.infty : Pt F)) _
      rw [Pt.nhds_infty]
      refine tendsto_sup.2 ⟨tendsto_pure_nhds _ _, tendsto_map'_iff.2 ?_⟩
      refine tendsto_pi_nhds.2 fun m ↦ ?_
      refine tendsto_nhds_of_eventually_eq (hF ?_)
      filter_upwards [(finite_singleton m).compl_mem_cofinite] with n hn
      exact decide_eq_false fun h ↦ hn h.symm
    | some n =>
      change Tendsto (mark F) (𝓝 (Pt.of n : Pt F)) _
      rw [Pt.nhds_of]
      exact tendsto_pure_nhds _ _
  injective := by
    rintro (_ | n) (_ | m) h
    · rfl
    · simpa [mark] using congrFun h m
    · simpa [mark] using congrFun h n
    · have := congrFun h n
      simp only [mark, decide_true] at this
      exact congrArg some (of_decide_eq_true this.symm)
  isClosed_range := by
    have : range (mark F) = ⋂ (m : ℕ) (n : ℕ) (_ : m ≠ n),
        {z : Cantor | z m = false ∨ z n = false} := by
      ext z
      simp only [mem_iInter, mem_ofPred_eq]
      constructor
      · rintro ⟨_ | k, rfl⟩ m n hmn
        · exact .inl rfl
        · by_cases h : m = k
          · exact .inr (decide_eq_false fun h' ↦ hmn (h.trans h'.symm))
          · exact .inl (decide_eq_false h)
      · intro h
        by_cases hz : ∃ k, z k = true
        · obtain ⟨k, hk⟩ := hz
          refine ⟨some k, funext fun m ↦ ?_⟩
          by_cases hm : m = k
          · simp [mark, hm, hk]
          · simp only [mark, hm, decide_false]
            exact ((h m k hm).resolve_right (by simp [hk])).symm
        · refine ⟨none, funext fun m ↦ ?_⟩
          exact (Bool.eq_false_iff.2 fun h' ↦ hz ⟨m, h'⟩).symm
    rw [this]
    refine isClosed_iInter fun m ↦ isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ ?_
    exact (isClosed_eq (continuous_apply m) continuous_const).union
      (isClosed_eq (continuous_apply n) continuous_const)

/-- The space is not compact if the filter is strictly smaller than the cofinite filter. -/
theorem Pt.not_compactSpace {A : Set ℕ} (hA : A ∈ F) (hAi : Aᶜ.Infinite) :
    ¬CompactSpace (Pt F) := by
  intro hc
  have h1 : IsOpen ((Pt.of (F := F) '' Aᶜ)ᶜ) := by
    refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
    cases p with
    | none =>
      change _ ∈ 𝓝 (Pt.infty : Pt F)
      rw [Pt.nhds_infty]
      refine mem_sup.2 ⟨hp, mem_map.2 (mem_of_superset hA ?_)⟩
      rintro n hn ⟨m, hm, h⟩
      exact hm (Option.some_injective _ h ▸ hn)
    | some n =>
      change _ ∈ 𝓝 (Pt.of n : Pt F)
      rw [Pt.nhds_of]
      exact hp
  have h2 := (isOpen_compl_iff.1 h1).isCompact
  have : DiscreteTopology ↥(Pt.of (F := F) '' Aᶜ) := by
    refine discreteTopology_subtype_iff'.2 ?_
    rintro _ ⟨n, hn, rfl⟩
    refine ⟨{Pt.of n}, isOpen_iff_mem_nhds.2 ?_, ?_⟩
    · rintro _ rfl
      rw [Pt.nhds_of]
      exact mem_singleton _
    · exact inter_eq_left.2 (singleton_subset_iff.2 ⟨n, hn, rfl⟩)
  exact hAi ((h2.finite ⟨this⟩).of_finite_image (Option.some_injective _).injOn)

/-- Every subset is a countable intersection of open sets. -/
theorem Pt.isGδ (hF : F ≤ cofinite) (A : Set (Pt F)) : IsGδ A := by
  have : T2Space (Pt F) := .of_injective_continuous (isEnds_mark hF).injective
    (isEnds_mark hF).continuous
  rw [← compl_compl A]
  exact (to_countable Aᶜ).isGδ_compl

/-- If the filter is countably generated, then the space is second countable. -/
theorem Pt.secondCountableTopology [F.IsCountablyGenerated] :
    SecondCountableTopology (Pt F) := by
  have : FirstCountableTopology (Pt F) := ⟨fun p ↦ by
    cases p with
    | none =>
      change (𝓝 (Pt.infty : Pt F)).IsCountablyGenerated
      rw [Pt.nhds_infty]
      infer_instance
    | some n =>
      change (𝓝 (Pt.of n : Pt F)).IsCountablyGenerated
      rw [Pt.nhds_of]
      infer_instance⟩
  infer_instance

/-- If the filter is not countably generated, then the space is not first countable. -/
theorem Pt.not_firstCountableTopology (hF : ¬F.IsCountablyGenerated) :
    ¬FirstCountableTopology (Pt F) := by
  intro _
  refine hF ?_
  have h1 : comap Pt.of (𝓝 (Pt.infty : Pt F)) = F := by
    have h2 : comap (Pt.of : ℕ → Pt F) (pure Pt.infty) = ⊥ := by
      refine empty_mem_iff_bot.1 ⟨{Pt.infty}, mem_pure.2 rfl, fun n hn ↦ ?_⟩
      exact Option.some_ne_none n hn
    rw [Pt.nhds_infty, comap_sup, h2, bot_sup_eq]
    exact comap_map (Option.some_injective _)
  rw [← h1]
  infer_instance

/-- For a free ultrafilter the space is not sequential. -/
theorem Pt.not_sequentialSpace : ¬SequentialSpace (Pt (hyperfilter ℕ : Filter ℕ)) := by
  intro _
  have hcl : IsClosed (range (Pt.of (F := (hyperfilter ℕ : Filter ℕ)))) := by
    refine SequentialSpace.isClosed_of_seq _ fun u p hu hup ↦ ?_
    choose v hv using hu
    obtain rfl : (fun n ↦ Pt.of (v n)) = u := funext hv
    cases p with
    | some n => exact ⟨n, rfl⟩
    | none =>
      exfalso
      have h1 : Tendsto v atTop (hyperfilter ℕ : Filter ℕ) := by
        intro A hA
        have h2 : insert Pt.infty (Pt.of '' A) ∈
            𝓝 (Pt.infty : Pt (hyperfilter ℕ : Filter ℕ)) := by
          rw [Pt.nhds_infty]
          exact mem_sup.2 ⟨mem_insert _ _, mem_map.2 (mem_of_superset hA fun n hn ↦
            mem_insert_of_mem _ ⟨n, hn, rfl⟩)⟩
        refine mem_map.2 ?_
        filter_upwards [mem_map.1 (hup h2)] with n hn
        rcases hn with hn | ⟨m, hm, hn⟩
        · exact absurd hn (Option.some_ne_none _)
        · have e : m = v n := Option.some_injective _ hn
          exact mem_preimage.2 (e ▸ hm : v n ∈ A)
      have h2 : map v atTop = (hyperfilter ℕ : Filter ℕ) := (hyperfilter ℕ).unique h1
      refine LiphamRefined.not_isCountablyGenerated_of_le_cofinite (hyperfilter ℕ)
        hyperfilter_le_cofinite ?_
      rw [← h2]
      infer_instance
  have h1 := hcl.isOpen_compl.mem_nhds (x := Pt.infty) fun ⟨n, hn⟩ ↦ Option.some_ne_none n hn
  rw [Pt.nhds_infty] at h1
  refine (hyperfilter ℕ).empty_notMem (mem_of_superset (mem_map.1 (mem_sup.1 h1).2) ?_)
  exact fun n hn ↦ hn ⟨n, rfl⟩

/-- The filter of all sets that contain almost all numbers with a given first component, for every
first component in a pairing of the natural numbers with themselves. -/
def fan : Filter ℕ := ⨆ n, map (Nat.pair n) atTop

/-- The filter contains all cofinite sets. -/
theorem fan_le_cofinite : fan ≤ cofinite := by
  refine iSup_le fun n ↦ ?_
  rw [← Nat.cofinite_eq_atTop]
  exact Function.Injective.tendsto_cofinite fun a b h ↦ (Nat.pair_eq_pair.1 h).2

/-- The filter is not countably generated. -/
theorem not_isCountablyGenerated_fan : ¬fan.IsCountablyGenerated := by
  intro _
  obtain ⟨B, hB⟩ := fan.exists_antitone_basis
  have h1 (n : ℕ) : ∃ m, Nat.pair n m ∈ B n :=
    (mem_map.1 (mem_iSup.1 (hB.mem n) n) |> Filter.Eventually.exists)
  choose m hm using h1
  have h2 : {k | ∀ n, k ≠ Nat.pair n (m n)} ∈ fan := by
    refine mem_iSup.2 fun n ↦ mem_map.2 ?_
    filter_upwards [eventually_gt_atTop (m n)] with k hk l h
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.1 h
    exact hk.false
  obtain ⟨n, hn⟩ := hB.mem_iff.1 h2
  exact hn (hm n) n rfl

/-- The space given by this filter is Fréchet–Urysohn. -/
theorem Pt.frechetUrysohnSpace : FrechetUrysohnSpace (Pt fan) where
  closure_subset_seqClosure A p hp := by
    by_cases hpA : p ∈ A
    · exact subset_seqClosure hpA
    cases p with
    | some n =>
      change (Pt.of n : Pt fan) ∈ closure A at hp
      rw [mem_closure_iff_frequently, Pt.nhds_of, frequently_pure] at hp
      exact absurd hp hpA
    | none =>
      change (Pt.infty : Pt fan) ∈ closure A at hp
      rw [mem_closure_iff_frequently, Pt.nhds_infty, frequently_sup, frequently_pure,
        frequently_map] at hp
      obtain ⟨n, hn⟩ := frequently_iSup.1 (hp.resolve_left hpA)
      obtain ⟨φ, hφ, hφA⟩ := extraction_of_frequently_atTop (frequently_map.1 hn)
      refine ⟨fun k ↦ Pt.of (Nat.pair n (φ k)), hφA, ?_⟩
      change Tendsto _ _ (𝓝 (Pt.infty : Pt fan))
      rw [Pt.nhds_infty]
      refine Tendsto.mono_right ?_ le_sup_right
      exact tendsto_map.comp (((tendsto_map (f := Nat.pair n)).mono_right
        (le_iSup (fun n ↦ map (Nat.pair n) atTop) n)).comp hφ.tendsto_atTop)

end Point

section Columns

/-- The product of the Cantor set and a convergent sequence. A neighbourhood of a point at infinity
may omit the other points with the same first coordinate. -/
structure Columns : Type where
  /-- The point of the Cantor set. -/
  digits : Cantor
  /-- The index in the convergent sequence, or `none` at infinity. -/
  level : Option ℕ

/-- The map that gives the topology. -/
def Columns.code (z : Columns) : (Cantor × Cantor) × (Cantor → Prop) :=
  ((z.digits, mark ⊥ z.level), fun x ↦ ¬(z.digits = x ∧ z.level ≠ none))

/-- The coarsest topology for which the coordinates are continuous. -/
instance : TopologicalSpace Columns := .induced Columns.code inferInstance

/-- The map to the Cantor set. -/
def Columns.toCantor (z : Columns) : Cantor := pair (z.digits, mark ⊥ z.level)

/-- The coordinates determine the topology. -/
theorem Columns.isInducing : IsInducing Columns.code := ⟨rfl⟩

/-- The space is mapped onto a closed subset of the Cantor set. -/
theorem isEnds_columns : IsEnds Columns.toCantor where
  continuous := isClosedEmbedding_pair.continuous.comp
    (continuous_fst.comp Columns.isInducing.continuous)
  injective := by
    rintro ⟨x, p⟩ ⟨y, q⟩ h
    have h1 := isClosedEmbedding_pair.injective h
    obtain rfl : x = y := congrArg Prod.fst h1
    exact congrArg _ ((isEnds_mark (F := ⊥) bot_le).injective (congrArg Prod.snd h1))
  isClosed_range := by
    have : range Columns.toCantor = pair '' (univ ×ˢ range (mark ⊥)) := by
      ext z
      constructor
      · rintro ⟨w, rfl⟩
        exact ⟨_, ⟨mem_univ _, w.level, rfl⟩, rfl⟩
      · rintro ⟨⟨x, _⟩, ⟨-, p, rfl⟩, rfl⟩
        exact ⟨⟨x, p⟩, rfl⟩
    rw [this]
    exact isClosedEmbedding_pair.isClosedMap _
      (isClosed_univ.prod (isEnds_mark (F := ⊥) bot_le).isClosed_range)

/-- The neighbourhoods of a point at infinity. -/
theorem Columns.nhds_infty (x : Cantor) : 𝓝 (⟨x, none⟩ : Columns) =
    comap (fun z : Columns ↦ (z.digits, mark ⊥ z.level)) (𝓝 (x, mark ⊥ none)) ⊓
      𝓟 {z : Columns | ¬(z.digits = x ∧ z.level ≠ none)} := by
  refine le_antisymm (le_inf ?_ ?_) ?_
  · exact ((continuous_fst.comp Columns.isInducing.continuous).tendsto _).le_comap
  · refine le_principal_iff.2 ?_
    have h1 : Continuous fun z : Columns ↦ ¬(z.digits = x ∧ z.level ≠ none) :=
      (continuous_apply x).comp (continuous_snd.comp Columns.isInducing.continuous)
    exact (continuous_Prop.1 h1).mem_nhds fun h ↦ h.2 rfl
  · rw [Columns.isInducing.nhds_eq_comap, ← tendsto_iff_comap]
    refine Tendsto.prodMk_nhds (tendsto_comap.mono_left inf_le_left) (tendsto_pi_nhds.2 fun y ↦ ?_)
    refine tendsto_nhds_Prop.2 fun _ ↦ ?_
    by_cases hy : x = y
    · subst hy
      exact mem_inf_of_right (mem_principal_self _)
    · refine mem_inf_of_left ⟨{w | w.1 ≠ y}, ?_, fun z hz h ↦ hz h.1⟩
      exact (isOpen_ne.preimage continuous_fst).mem_nhds hy

/-- The neighbourhoods of the other points. -/
theorem Columns.nhds_some (x : Cantor) (n : ℕ) : 𝓝 (⟨x, some n⟩ : Columns) =
    comap (fun z : Columns ↦ (z.digits, mark ⊥ z.level)) (𝓝 (x, mark ⊥ (some n))) := by
  refine le_antisymm ?_ ?_
  · exact ((continuous_fst.comp Columns.isInducing.continuous).tendsto _).le_comap
  · rw [Columns.isInducing.nhds_eq_comap, ← tendsto_iff_comap]
    refine Tendsto.prodMk_nhds tendsto_comap (tendsto_pi_nhds.2 fun y ↦ ?_)
    refine tendsto_nhds_Prop.2 fun h' ↦ ?_
    have hy : x ≠ y := fun hy ↦ h' ⟨hy, Option.some_ne_none n⟩
    refine ⟨{w | w.1 ≠ y}, ?_, fun z hz h ↦ hz h.1⟩
    exact (isOpen_ne.preimage continuous_fst).mem_nhds hy

/-- The space is first countable. -/
instance : FirstCountableTopology Columns := ⟨fun z ↦ by
  obtain ⟨x, _ | n⟩ := z
  · rw [Columns.nhds_infty]; infer_instance
  · rw [Columns.nhds_some]; infer_instance⟩

/-- The space is a union of countably many compact subsets. -/
instance : SigmaCompactSpace Columns := by
  have h1 (p : Option ℕ) : Continuous fun x : Cantor ↦ (⟨x, p⟩ : Columns) := by
    refine Columns.isInducing.continuous_iff.2 (Continuous.prodMk (by fun_prop)
      (continuous_pi fun y ↦ continuous_Prop.2 ?_))
    by_cases hp : p = none
    · convert isOpen_univ using 1
      exact eq_univ_of_forall fun x h ↦ h.2 hp
    · convert isOpen_ne (x := y) using 1
      ext x
      exact ⟨fun h hx ↦ h ⟨hx, hp⟩, fun h hx ↦ h hx.1⟩
  refine isSigmaCompact_univ_iff.1 ?_
  have h2 : (univ : Set Columns) = ⋃ p : Option ℕ, range fun x : Cantor ↦ (⟨x, p⟩ : Columns) :=
    Eq.symm (iUnion_eq_univ_iff.2 fun z ↦ ⟨z.level, z.digits, rfl⟩)
  rw [h2]
  exact isSigmaCompact_iUnion _ fun p ↦ (isCompact_range (h1 p)).isSigmaCompact

/-- The space is not second countable. -/
theorem Columns.not_secondCountableTopology : ¬SecondCountableTopology Columns := by
  intro _
  have h1 (x : Cantor) : ∃ B ∈ TopologicalSpace.countableBasis Columns,
      ∃ O ∈ TopologicalSpace.countableBasis Cantor, ∃ n : ℕ, x ∈ O ∧
        (∀ y ∈ O, y ≠ x → (⟨y, some n⟩ : Columns) ∈ B) ∧ (⟨x, some n⟩ : Columns) ∉ B := by
    have hN : {z : Columns | ¬(z.digits = x ∧ z.level ≠ none)} ∈ 𝓝 (⟨x, none⟩ : Columns) := by
      rw [Columns.nhds_infty]
      exact mem_inf_of_right (mem_principal_self _)
    obtain ⟨B, ⟨hB, hxB⟩, hBN⟩ :=
      (TopologicalSpace.isBasis_countableBasis Columns).nhds_hasBasis.mem_iff.1 hN
    have hB' := (TopologicalSpace.isOpen_of_mem_countableBasis hB).mem_nhds hxB
    rw [Columns.nhds_infty] at hB'
    obtain ⟨U', hU', hUU⟩ := mem_inf_principal.1 hB'
    obtain ⟨O', hO', V, hV, hOV⟩ := mem_nhds_prod_iff.1 hU'
    obtain ⟨O, ⟨hO, hxO⟩, hOO⟩ :=
      (TopologicalSpace.isBasis_countableBasis Cantor).nhds_hasBasis.mem_iff.1 hO'
    have h2 : Tendsto (fun n : ℕ ↦ mark ⊥ (some n)) atTop (𝓝 (mark ⊥ none)) := by
      refine tendsto_pi_nhds.2 fun m ↦ tendsto_nhds_of_eventually_eq ?_
      filter_upwards [eventually_gt_atTop m] with n hn
      exact decide_eq_false hn.ne
    obtain ⟨n, hn⟩ := (h2.eventually hV).exists
    refine ⟨B, hB, O, hO, n, hxO, fun y hy hyx ↦ ?_, fun h ↦ hBN h ⟨rfl, Option.some_ne_none n⟩⟩
    exact hUU (hOV (mk_mem_prod (hOO hy) hn)) fun h ↦ hyx h.1
  choose B hB O hO n hx h2 h3 using h1
  have := (TopologicalSpace.countable_countableBasis Columns).to_subtype
  have := (TopologicalSpace.countable_countableBasis Cantor).to_subtype
  have hinj : Function.Injective fun x : Cantor ↦
      ((⟨B x, hB x⟩, ⟨O x, hO x⟩, n x) : TopologicalSpace.countableBasis Columns ×
        TopologicalSpace.countableBasis Cantor × ℕ) := by
    intro x y h
    by_contra hxy
    have e1 : B x = B y := congrArg Subtype.val (congrArg Prod.fst h)
    have e2 : O x = O y := congrArg Subtype.val (congrArg (fun z ↦ z.2.1) h)
    have e3 : n x = n y := congrArg (fun z ↦ z.2.2) h
    refine h3 y ?_
    rw [← e1, ← e3]
    exact h2 x y (e2 ▸ hx y) (Ne.symm hxy)
  have : Countable Cantor := hinj.countable
  exact not_countable (α := Cantor) this

end Columns

section Dense

/-- The Cantor set has no isolated points. -/
instance (x : Cantor) : (𝓝[≠] x).NeBot := by
  have h1 : Tendsto (fun n ↦ Function.update x n (!x n)) atTop (𝓝[≠] x) := by
    refine tendsto_nhdsWithin_iff.2 ⟨tendsto_pi_nhds.2 fun m ↦ ?_, .of_forall fun n h ↦ ?_⟩
    · refine tendsto_nhds_of_eventually_eq ?_
      filter_upwards [eventually_gt_atTop m] with n hn
      exact Function.update_of_ne hn.ne _ _
    · have := congrFun h n
      simp at this
  exact h1.neBot

/-- The binary digits of a natural number. -/
def bits (n : ℕ) : Cantor := fun m ↦ n.testBit m

/-- A natural number is determined by its digits. -/
theorem bits_injective : Function.Injective bits := fun _ _ h ↦
  Nat.eq_of_testBit_eq fun m ↦ congrFun h m

/-- Sequences of digits of natural numbers are dense. -/
theorem dense_bits : Dense (range bits) := by
  intro x
  refine mem_closure_iff_nhds.2 fun N hN ↦ ?_
  rw [nhds_pi, Filter.mem_pi] at hN
  obtain ⟨J, hJ, w, hw, hJN⟩ := hN
  obtain ⟨m, hm⟩ := hJ.bddAbove
  refine ⟨bits (Nat.ofBits fun k : Fin (m + 1) ↦ x k), hJN fun k hk ↦ ?_, _, rfl⟩
  have : bits (Nat.ofBits fun k : Fin (m + 1) ↦ x k) k = x k :=
    Nat.testBit_ofBits_lt _ _ (Nat.lt_succ_of_le (hm hk))
  rw [this]
  exact mem_of_mem_nhds (hw k)

/-- A countable intersection of dense open sets in the Cantor set contains a point that is not the
sequence of digits of a natural number. -/
theorem exists_mem_iInter {G : ℕ → Set Cantor} (hG : ∀ n, IsOpen (G n)) (hd : ∀ n, Dense (G n)) :
    ∃ x, x ∉ range bits ∧ ∀ n, x ∈ G n := by
  have h1 (n : ℕ) : Dense (G n ∩ {bits n}ᶜ) :=
    (hd n).inter_of_isOpen_left (dense_compl_singleton _) (hG n)
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat
    (fun n ↦ (hG n).inter isOpen_compl_singleton) h1).nonempty
  rw [mem_iInter] at hx
  exact ⟨x, fun ⟨n, hn⟩ ↦ (hx n).2 hn.symm, fun n ↦ (hx n).1⟩

/-- The Cantor set, refined so that the sequences of digits of natural numbers form a closed
discrete subset. -/
abbrev Dotted : Type := Refined bits

/-- The open sets of this space. -/
theorem Dotted.isOpen_iff {U : Set Dotted} : IsOpen U ↔ ∀ x ∈ U, ∃ V : Set Cantor, IsOpen V ∧
    Refined.val x ∈ V ∧ ∀ z ∈ V, z ∉ range bits → Refined.mk bits z ∈ U :=
  ⟨fun h ↦ h.1, fun h ↦ ⟨h, isOpen_discrete _⟩⟩

/-- The space is mapped onto the Cantor set. -/
theorem isEnds_dotted : IsEnds (Refined.val : Dotted → Cantor) where
  continuous := ⟨fun V hV ↦ Dotted.isOpen_iff.2 fun _ hx ↦ ⟨V, hV, hx, fun _ hz _ ↦ hz⟩⟩
  injective := Function.injective_id
  isClosed_range := by
    have : range (Refined.val : Dotted → Cantor) = univ := range_id
    rw [this]
    exact isClosed_univ

/-- The basic open sets of the refined Cantor set. -/
def Dotted.basic (z : Set Cantor × Option ℕ) : Set Dotted :=
  {x | Refined.val x ∈ z.1 ∧ (Refined.val x ∈ range bits → ∃ n, z.2 = some n ∧
    Refined.val x = bits n)}

/-- The space is second countable. -/
instance : SecondCountableTopology Dotted := by
  have hf : TopologicalSpace.IsTopologicalBasis
      (Dotted.basic '' (TopologicalSpace.countableBasis Cantor ×ˢ univ)) := by
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
    · rintro _ ⟨⟨V, o⟩, ⟨hV, -⟩, rfl⟩
      exact Dotted.isOpen_iff.2 fun x hx ↦ ⟨V, TopologicalSpace.isOpen_of_mem_countableBasis hV,
        hx.1, fun z hz hj ↦ ⟨hz, fun h' ↦ absurd h' hj⟩⟩
    · obtain ⟨V, hV, hxV, hVU⟩ := Dotted.isOpen_iff.1 hU x hx
      obtain ⟨V', hV', hxV', hs⟩ := (TopologicalSpace.isBasis_countableBasis Cantor
        ).exists_subset_of_mem_open hxV hV
      by_cases hj : Refined.val x ∈ range bits
      · obtain ⟨n, hn⟩ := hj
        refine ⟨_, ⟨(V', some n), ⟨hV', mem_univ _⟩, rfl⟩, ⟨hxV', fun _ ↦ ⟨n, rfl, hn.symm⟩⟩, ?_⟩
        rintro z ⟨h1, h2⟩
        by_cases hz : Refined.val z ∈ range bits
        · obtain ⟨m, hm, hzm⟩ := h2 hz
          obtain rfl := Option.some_injective _ hm
          have e : z = x := hzm.trans hn
          exact e ▸ hx
        · exact hVU _ (hs h1) hz
      · refine ⟨_, ⟨(V', none), ⟨hV', mem_univ _⟩, rfl⟩, ⟨hxV', fun h' ↦ absurd h' hj⟩, ?_⟩
        rintro z ⟨h1, h2⟩
        refine hVU _ (hs h1) fun h' ↦ ?_
        obtain ⟨n, hn, -⟩ := h2 h'
        exact Option.some_ne_none n hn.symm
  exact hf.secondCountableTopology
    (((TopologicalSpace.countable_countableBasis Cantor).prod countable_univ).image _)

/-- The refined Cantor set is not countably metacompact. -/
theorem Dotted.not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Dotted := by
  intro hc
  let U (n : ℕ) : Set Dotted := {x | Refined.val x ∈ range bits → Refined.val x = bits n}
  obtain ⟨𝒱, h𝒱, hcov, hfin, href⟩ := hc.pointFinite_refinement (range U) (countable_range U)
    (by
      rintro _ ⟨n, rfl⟩
      exact Dotted.isOpen_iff.2 fun x _ ↦ ⟨univ, isOpen_univ, mem_univ _,
        fun z _ hj h' ↦ absurd h' hj⟩)
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : Refined.val x ∈ range bits
      · obtain ⟨n, hn⟩ := hx
        exact ⟨U n, ⟨n, rfl⟩, fun _ ↦ hn.symm⟩
      · exact ⟨U 0, ⟨0, rfl⟩, fun h ↦ absurd h hx⟩)
  have h1 (n : ℕ) : ∃ v ∈ 𝒱, Refined.mk bits (bits n) ∈ v := by
    have : Refined.mk bits (bits n) ∈ ⋃₀ 𝒱 := hcov ▸ mem_univ _
    exact this
  choose v hv hnv using h1
  have hvU (n : ℕ) : v n ⊆ U n := by
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := href _ (hv n)
    have : n = m := bits_injective (hm (hnv n) ⟨n, rfl⟩)
    exact this ▸ hm
  have hinj : Function.Injective v := fun n m h ↦
    bits_injective (hvU m (h ▸ hnv n) ⟨n, rfl⟩)
  choose O hO hnO hOv using fun n ↦ Dotted.isOpen_iff.1 (h𝒱 _ (hv n)) _ (hnv n)
  obtain ⟨x, hx, hxG⟩ := exists_mem_iInter (G := fun n ↦ ⋃ k ≥ n, O k)
    (fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hO k) fun n ↦ by
      have h2 : Dense (range bits \ bits '' Iio n) :=
        dense_bits.sdiff_finite ((finite_Iio n).image _)
      refine h2.mono ?_
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      exact mem_iUnion₂.2 ⟨k, not_lt.1 fun h ↦ hk ⟨k, h, rfl⟩, hnO k⟩
  have h2 : {n | Refined.mk bits x ∈ v n}.Infinite := by
    refine infinite_of_not_bddAbove fun ⟨N, hN⟩ ↦ ?_
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (hxG (N + 1))
    exact (Nat.lt_of_succ_le hk).not_ge (hN (hOv k x hxk hx))
  refine h2 (Finite.of_finite_image (f := fun n ↦ (⟨v n, hv n⟩ : 𝒱))
    ((hfin (Refined.mk bits x)).subset ?_) fun n _ m _ h ↦ hinj (congrArg Subtype.val h))
  rintro _ ⟨n, hn, rfl⟩
  exact hn

/-- The topological sum of the set of all digit sequences of natural numbers and its complement. -/
abbrev Split : Type := ↥(range bits)ᶜ ⊕ ↥(range bits)

/-- The space is mapped onto the Cantor set. -/
theorem isEnds_split : IsEnds (Sum.elim Subtype.val Subtype.val : Split → Cantor) where
  continuous := continuous_subtypeVal.sumElim continuous_subtypeVal
  injective := by
    rintro (x | x) (y | y) h
    · exact congrArg _ (Subtype.ext h)
    · exact absurd (show (x : Cantor) ∈ range bits from
        (show (x : Cantor) = y from h) ▸ y.property) x.property
    · exact absurd (show (y : Cantor) ∈ range bits from
        (show (x : Cantor) = y from h) ▸ x.property) y.property
    · exact congrArg _ (Subtype.ext h)
  isClosed_range := by
    rw [Sum.elim_range, Subtype.range_val, Subtype.range_val, compl_union_self]
    exact isClosed_univ

/-- The sum is not a union of countably many compact subsets. -/
theorem Split.not_sigmaCompactSpace : ¬SigmaCompactSpace Split := by
  intro _
  have h1 : SigmaCompactSpace ↥(range bits)ᶜ :=
    (IsClosedEmbedding.inl (X := ↥(range bits)ᶜ) (Y := ↥(range bits))).sigmaCompactSpace
  have hd := exists_mem_iInter (G := fun n ↦ (Subtype.val '' compactCovering ↥(range bits)ᶜ n)ᶜ)
    (fun n ↦ ((isCompact_compactCovering _ n).image continuous_subtypeVal).isClosed.isOpen_compl)
    fun n ↦ dense_bits.mono fun x hx ⟨y, _, hy⟩ ↦ y.property (hy ▸ hx)
  obtain ⟨x, hx, h2⟩ := hd
  obtain ⟨n, hn⟩ := exists_mem_compactCovering (⟨x, hx⟩ : ↥(range bits)ᶜ)
  exact h2 n ⟨_, hn, rfl⟩

/-- Every closed subset of the sum is a countable intersection of open sets. -/
theorem Split.isGδ {A : Set Split} (hA : IsClosed A) : IsGδ A := by
  have := TopologicalSpace.metrizableSpace_of_t3_secondCountable Split
  let := TopologicalSpace.metrizableSpaceMetric Split
  exact hA.isGδ

/-- The Cantor set with the discrete topology. -/
def Discrete : Type := Cantor

/-- All sets are open. -/
instance : TopologicalSpace Discrete := ⊥

/-- The space is discrete. -/
instance : DiscreteTopology Discrete := ⟨rfl⟩

/-- The space is uncountable. -/
instance : Uncountable Discrete := inferInstanceAs (Uncountable Cantor)

/-- The identity map of the Cantor set. -/
def Discrete.val : Discrete → Cantor := id

/-- The space is mapped onto the Cantor set. -/
theorem isEnds_discrete : IsEnds Discrete.val where
  continuous := continuous_of_discreteTopology
  injective := Function.injective_id
  isClosed_range := by
    have : range Discrete.val = univ := range_id
    rw [this]
    exact isClosed_univ

/-- If all closed subsets of two spaces are countable intersections of open sets, then this holds in
the topological sum. -/
theorem isGδ_sum {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (hY : ∀ A : Set Y, IsClosed A → IsGδ A) (hZ : ∀ A : Set Z, IsClosed A → IsGδ A)
    {A : Set (Y ⊕ Z)} (hA : IsClosed A) : IsGδ A := by
  obtain ⟨O, hO, h1⟩ := isGδ_iff_eq_iInter_nat.1 (hY _ (hA.preimage continuous_inl))
  obtain ⟨W, hW, h2⟩ := isGδ_iff_eq_iInter_nat.1 (hZ _ (hA.preimage continuous_inr))
  have : A = ⋂ n, (Sum.inl '' O n ∪ Sum.inr '' W n) := by
    ext (y | z)
    · have : Sum.inl y ∈ A ↔ y ∈ ⋂ n, O n := by rw [← h1]; rfl
      simp [this]
    · have : Sum.inr z ∈ A ↔ z ∈ ⋂ n, W n := by rw [← h2]; rfl
      simp [this]
  rw [this]
  exact .iInter_of_isOpen fun n ↦ (isOpenMap_inl _ (hO n)).union (isOpenMap_inr _ (hW n))

end Dense

end EndTree

end TopologyByExample
