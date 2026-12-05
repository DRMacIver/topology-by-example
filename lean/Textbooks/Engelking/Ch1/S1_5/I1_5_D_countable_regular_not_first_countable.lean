import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_17
open Set Topology Filter
namespace Engelking

/-!
The example: take `ℕ × ℕ` (countable, all points isolated) and add one point `∞ = none`.
Its neighbourhoods of `∞` are `{∞} ∪ A` where `A` lies in the filter `colF` of sets that contain,
for all but finitely many columns `m`, all but finitely many points of column `m`. This filter
contains all co-singletons, which makes the space `T₁` and regular, but it has no countable base.
-/

/-- The filter on `ℕ × ℕ`: `A` belongs to it iff for all large `m` the column `m` of `A` is
cofinite. -/
def colF : Filter (ℕ × ℕ) where
  sets := {s | ∀ᶠ m in atTop, ∀ᶠ n in atTop, (m, n) ∈ s}
  univ_sets := Filter.Eventually.of_forall fun _ => Filter.Eventually.of_forall fun _ => trivial
  sets_of_superset := fun hs hst => hs.mono fun _ hm => hm.mono fun _ hn => hst hn
  inter_sets := fun hs ht => (hs.and ht).mono fun _ hm => (hm.1.and hm.2).mono fun _ hn => ⟨hn.1, hn.2⟩

theorem mem_colF {s : Set (ℕ × ℕ)} :
    s ∈ colF ↔ ∀ᶠ m in atTop, ∀ᶠ n in atTop, (m, n) ∈ s :=
  Iff.rfl

/-- Co-singletons belong to `colF`. -/
theorem compl_singleton_mem_colF (y : ℕ × ℕ) : ({y}ᶜ : Set (ℕ × ℕ)) ∈ colF := by
  rw [mem_colF]
  refine Filter.eventually_atTop.2 ⟨y.1 + 1, fun m hm => Filter.Eventually.of_forall fun n => ?_⟩
  intro h
  have hm' : m = y.1 := congrArg Prod.fst (Set.mem_singleton_iff.1 h)
  omega

/-- The open-set predicate: `U` is open iff it misses `∞`, or its trace on `ℕ × ℕ` lies in `colF`. -/
def exOpen (U : Set (Option (ℕ × ℕ))) : Prop :=
  none ∉ U ∨ Option.some ⁻¹' U ∈ colF

/-- The topology of the example. -/
instance exTop : TopologicalSpace (Option (ℕ × ℕ)) where
  IsOpen := exOpen
  isOpen_univ := Or.inr (by rw [Set.preimage_univ]; exact univ_mem)
  isOpen_inter := by
    intro U V hU hV
    rcases hU with hU | hU
    · exact Or.inl fun h => hU h.1
    rcases hV with hV | hV
    · exact Or.inl fun h => hV h.2
    exact Or.inr (by rw [Set.preimage_inter]; exact inter_mem hU hV)
  isOpen_sUnion := by
    intro S hS
    by_cases h : none ∈ ⋃₀ S
    · obtain ⟨U, hUS, hnU⟩ := h
      rcases hS U hUS with hU | hU
      · exact absurd hnU hU
      · refine Or.inr (mem_of_superset hU fun p hp => ⟨U, hUS, hp⟩)
    · exact Or.inl h

theorem isOpen_iff_exOpen {U : Set (Option (ℕ × ℕ))} : IsOpen U ↔ exOpen U := Iff.rfl

theorem preimage_some_compl_singleton (y : ℕ × ℕ) :
    Option.some ⁻¹' ({Option.some y}ᶜ : Set (Option (ℕ × ℕ))) = ({y}ᶜ : Set (ℕ × ℕ)) := by
  ext p
  simp

/-- The diagonal step: for countably many members of `colF` there is a member of `colF`
containing none of them. -/
theorem exists_not_subset_colF (G : ℕ → Set (ℕ × ℕ)) (hG : ∀ n, G n ∈ colF) :
    ∃ W ∈ colF, ∀ n, ¬ G n ⊆ W := by
  have hM : ∀ k, ∃ M : ℕ, ∀ m, M ≤ m → ∀ᶠ n in atTop, (m, n) ∈ G k := fun k =>
    Filter.eventually_atTop.1 (mem_colF.1 (hG k))
  choose M hM using hM
  have hT : ∀ k m : ℕ, ∃ N : ℕ, m < M k ∨ ∀ n, N ≤ n → (m, n) ∈ G k := by
    intro k m
    by_cases h : m < M k
    · exact ⟨0, Or.inl h⟩
    · obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hM k m (by omega))
      exact ⟨N, Or.inr hN⟩
  choose T hT using hT
  refine ⟨{p | ∑ k ∈ Finset.range (p.1 + 1), T k p.1 < p.2}, ?_, ?_⟩
  · rw [mem_colF]
    refine Filter.Eventually.of_forall fun m => Filter.eventually_atTop.2 ⟨(∑ k ∈ Finset.range (m + 1), T k m) + 1, fun n hn => ?_⟩
    show ∑ k ∈ Finset.range (m + 1), T k m < n
    omega
  · intro k hsub
    have hm1 : ¬ (k + M k) < M k := by omega
    have hpt : (k + M k, T k (k + M k)) ∈ G k :=
      ((hT k (k + M k)).resolve_left hm1) (T k (k + M k)) le_rfl
    have hin := hsub hpt
    have hle : T k (k + M k) ≤ ∑ k' ∈ Finset.range (k + M k + 1), T k' (k + M k) :=
      Finset.single_le_sum (f := fun k' => T k' (k + M k)) (fun _ _ => Nat.zero_le _)
        (Finset.mem_range.2 (by omega))
    have hin' : ∑ k' ∈ Finset.range (k + M k + 1), T k' (k + M k) < T k (k + M k) := hin
    omega

/-- Neighbourhoods of `∞` have traces in `colF`. -/
theorem nhds_none_preimage {s : Set (Option (ℕ × ℕ))} (hs : s ∈ 𝓝 none) :
    Option.some ⁻¹' s ∈ colF := by
  obtain ⟨V, hVs, hVo, hnV⟩ := mem_nhds_iff.1 hs
  have hV : Option.some ⁻¹' V ∈ colF := (isOpen_iff_exOpen.1 hVo).resolve_left (fun h => h hnV)
  exact mem_of_superset hV (Set.preimage_mono hVs)

/-- The space is `T₁` and regular. -/
theorem isRegular_exTop : IsRegularSpace (Option (ℕ × ℕ)) := by
  refine ⟨⟨fun x => ?_⟩, fun x K hK hx => ?_⟩
  · refine isOpen_compl_iff.1 ?_
    cases x with
    | none => exact isOpen_iff_exOpen.2 (Or.inl (by simp))
    | some y =>
      refine isOpen_iff_exOpen.2 (Or.inr ?_)
      rw [preimage_some_compl_singleton]
      exact compl_singleton_mem_colF y
  · cases x with
    | none =>
      refine ⟨Kᶜ, K, hK.isOpen_compl, isOpen_iff_exOpen.2 (Or.inl hx), hx, subset_rfl,
        Set.compl_inter_self K⟩
    | some y =>
      refine ⟨{Option.some y}, {Option.some y}ᶜ, isOpen_iff_exOpen.2 (Or.inl (by simp)),
        isOpen_iff_exOpen.2 (Or.inr ?_), rfl, ?_, Set.inter_compl_self _⟩
      · rw [preimage_some_compl_singleton]
        exact compl_singleton_mem_colF y
      · intro z hz hzy
        have hz' : z = Option.some y := Set.mem_singleton_iff.1 hzy
        subst hz'
        exact hx hz

/-- The space is not first countable at `∞`. -/
theorem not_firstCountable_exTop : ¬ FirstCountable (Option (ℕ × ℕ)) := by
  intro h
  have hfc : FirstCountableTopology (Option (ℕ × ℕ)) := firstCountable_iff.1 h
  obtain ⟨b, hb⟩ := (Filter.isCountablyGenerated_iff_exists_antitone_basis).1
    (hfc.nhds_generated_countable none)
  obtain ⟨W, hW, hnot⟩ := exists_not_subset_colF (fun n => Option.some ⁻¹' b n)
    (fun n => nhds_none_preimage (hb.mem_of_mem trivial))
  set O : Set (Option (ℕ × ℕ)) := insert none (Option.some '' W) with hO
  have hpre : Option.some ⁻¹' O = W := by
    ext p
    simp [hO]
  have hOopen : IsOpen O := isOpen_iff_exOpen.2 (Or.inr (by rw [hpre]; exact hW))
  have hnO : none ∈ O := Set.mem_insert _ _
  obtain ⟨n, hsub⟩ := hb.mem_iff.1 (hOopen.mem_nhds hnO)
  apply hnot n
  intro p hp
  have hpO : Option.some p ∈ O := hsub hp
  have : p ∈ Option.some ⁻¹' O := hpO
  rw [hpre] at this
  exact this

/-- Engelking 1.5.D.countable-regular-not-first-countable. There exists a countable regular
space which does not satisfy the first axiom of countability. -/
theorem exists_countable_regular_not_firstCountable :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ IsRegularSpace X ∧ ¬ FirstCountable X :=
  ⟨Option (ℕ × ℕ), exTop, inferInstance, isRegular_exTop, not_firstCountable_exTop⟩

/-- Engelking 1.5.D.countable-regular-not-first-countable. There exists a countable regular
space which does not satisfy the second axiom of countability. This follows a fortiori from the
previous statement, since the second axiom implies the first. -/
theorem exists_countable_regular_not_secondCountable :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ IsRegularSpace X ∧ ¬ SecondCountable X := by
  refine ⟨Option (ℕ × ℕ), exTop, inferInstance, isRegular_exTop, fun h => ?_⟩
  have h2 : SecondCountableTopology (Option (ℕ × ℕ)) := secondCountable_iff.1 h
  exact not_firstCountable_exTop (firstCountable_iff.2 inferInstance)

end Engelking
