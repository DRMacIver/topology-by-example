import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

/-- Engelking 1.3.ex.G (local). An ordinal is *odd* if it has the form `l + (2k + 1)` where `l` is
zero or a limit ordinal and `k` is a natural number. Every positive ordinal is then either odd or
even, and limit ordinals are even. -/
-- LOCAL DEF
def IsOddOrdinal (α : Ordinal.{0}) : Prop :=
  ∃ l : Ordinal.{0}, (l = 0 ∨ Order.IsSuccLimit l) ∧
    ∃ k : ℕ, α = l + ((2 * k + 1 : ℕ) : Ordinal.{0})

open scoped Classical in
/-- Engelking 1.3.ex.G (local). The transfinite family `𝓕_α` of the book: `𝓕_0` is the family of
closed sets; for odd `α > 0` it consists of the countable unions of sets from `⋃_{ξ<α} 𝓕_ξ`, and
for even `α > 0` of the countable intersections of such sets. Defined by well-founded recursion
on the ordinal. -/
-- LOCAL DEF
noncomputable def borelHierarchy (α : Ordinal.{0}) : Set (Set ℝ) :=
  WellFounded.fix (C := fun _ => Set (Set ℝ)) (wellFounded_lt (α := Ordinal.{0}))
    (fun β ih =>
      let below : Set (Set ℝ) := ⋃ (ξ : Ordinal.{0}) (h : ξ < β), ih ξ h
      if β = 0 then {A : Set ℝ | IsClosed A}
      else if IsOddOrdinal β then
        {A : Set ℝ | ∃ S : ℕ → Set ℝ, (∀ n, S n ∈ below) ∧ A = ⋃ n, S n}
      else
        {A : Set ℝ | ∃ S : ℕ → Set ℝ, (∀ n, S n ∈ below) ∧ A = ⋂ n, S n})
    α

/-- Engelking 1.3.ex.G. Every open subset of the real line is an F_σ-set. -/
theorem isFsigma_of_isOpen_real {U : Set ℝ} (hU : IsOpen U) : Engelking.IsFsigma U := by
  -- the complement of an open set is closed, hence G_delta; take complements.
  rw [isFsigma_iff_isGδ_compl]
  exact hU.isClosed_compl.isGδ

/-! ### Unfolding the hierarchy -/

theorem ebh_odd_ne_zero {β : Ordinal.{0}} (h : IsOddOrdinal β) : β ≠ 0 := by
  unfold IsOddOrdinal at h
  obtain ⟨l, _, k, rfl⟩ := h
  intro h0
  have h1 : (0 : Ordinal.{0}) < ((2 * k + 1 : ℕ) : Ordinal.{0}) := by
    exact_mod_cast Nat.succ_pos _
  have h2 : ((2 * k + 1 : ℕ) : Ordinal.{0}) ≤ l + ((2 * k + 1 : ℕ) : Ordinal.{0}) :=
    le_add_left (le_refl _)
  rw [h0] at h2
  exact absurd h2 (not_le.2 h1)

theorem ebh_zero : borelHierarchy 0 = {A : Set ℝ | IsClosed A} := by
  rw [borelHierarchy, WellFounded.fix_eq]
  simp

theorem ebh_odd {β : Ordinal.{0}} (hβ : IsOddOrdinal β) :
    borelHierarchy β = {A : Set ℝ | ∃ S : ℕ → Set ℝ,
      (∀ n, S n ∈ ⋃ (ξ : Ordinal.{0}) (_ : ξ < β), borelHierarchy ξ) ∧ A = ⋃ n, S n} := by
  rw [borelHierarchy, WellFounded.fix_eq]
  dsimp only
  rw [ite_eq_right (ebh_odd_ne_zero hβ), ite_eq_left hβ]
  rfl

theorem ebh_even {β : Ordinal.{0}} (hβ : β ≠ 0) (hodd : ¬ IsOddOrdinal β) :
    borelHierarchy β = {A : Set ℝ | ∃ S : ℕ → Set ℝ,
      (∀ n, S n ∈ ⋃ (ξ : Ordinal.{0}) (_ : ξ < β), borelHierarchy ξ) ∧ A = ⋂ n, S n} := by
  rw [borelHierarchy, WellFounded.fix_eq]
  dsimp only
  rw [ite_eq_right hβ, ite_eq_right hodd]
  rfl

theorem ebh_mem_odd {β : Ordinal.{0}} (hβ : IsOddOrdinal β) {A : Set ℝ} :
    A ∈ borelHierarchy β ↔ ∃ S : ℕ → Set ℝ,
      (∀ n, ∃ ξ, ξ < β ∧ S n ∈ borelHierarchy ξ) ∧ A = ⋃ n, S n := by
  rw [ebh_odd hβ]
  simp only [Set.mem_ofPred_eq, Set.mem_iUnion, exists_prop]

theorem ebh_mem_even {β : Ordinal.{0}} (hβ : β ≠ 0) (hodd : ¬ IsOddOrdinal β) {A : Set ℝ} :
    A ∈ borelHierarchy β ↔ ∃ S : ℕ → Set ℝ,
      (∀ n, ∃ ξ, ξ < β ∧ S n ∈ borelHierarchy ξ) ∧ A = ⋂ n, S n := by
  rw [ebh_even hβ hodd]
  simp only [Set.mem_ofPred_eq, Set.mem_iUnion, exists_prop]

theorem ebh_closed_mem (α : Ordinal.{0}) {F : Set ℝ} (hF : IsClosed F) :
    F ∈ borelHierarchy α := by
  have hF0 : F ∈ borelHierarchy 0 := by
    rw [ebh_zero]
    exact hF
  rcases eq_or_ne α 0 with rfl | hα
  · exact hF0
  · by_cases hodd : IsOddOrdinal α
    · rw [ebh_mem_odd hodd]
      exact ⟨fun _ => F, fun _ => ⟨0, pos_iff_ne_zero.2 hα, hF0⟩, (iUnion_const F).symm⟩
    · rw [ebh_mem_even hα hodd]
      exact ⟨fun _ => F, fun _ => ⟨0, pos_iff_ne_zero.2 hα, hF0⟩, (iInter_const F).symm⟩

/-! ### Ordinal bookkeeping below ω₁ -/

theorem ebh_odd_one : IsOddOrdinal (1 : Ordinal.{0}) :=
  ⟨0, Or.inl rfl, 0, by simp⟩

theorem ebh_add_lt {x y : Ordinal.{0}} (hx : x < Ordinal.omega 1) (hy : y < Ordinal.omega 1) :
    x + y < Ordinal.omega 1 := by
  rw [← Cardinal.ord_aleph] at hx hy ⊢
  exact Ordinal.isPrincipal_add_ord (Cardinal.aleph0_le_aleph 1) hx hy

theorem ebh_one_lt : (1 : Ordinal.{0}) < Ordinal.omega 1 :=
  Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one

theorem ebh_bound (f : ℕ → Ordinal.{0}) (hf : ∀ n, f n < Ordinal.omega 1) :
    ∃ s : Ordinal.{0}, s < Ordinal.omega 1 ∧ ∀ n, f n ≤ s :=
  ⟨⨆ n, f n, Ordinal.iSup_lt_omega_one hf, fun n => le_ciSup (Ordinal.bddAbove_of_small (s := Set.range f)) n⟩

theorem ebh_odd_bound (f : ℕ → Ordinal.{0}) (hf : ∀ n, f n < Ordinal.omega 1) :
    ∃ β : Ordinal.{0}, β < Ordinal.omega 1 ∧ IsOddOrdinal β ∧ ∀ n, f n < β := by
  obtain ⟨s, hs, hle⟩ := ebh_bound f hf
  refine ⟨(s + Ordinal.omega0) + 1, ebh_add_lt (ebh_add_lt hs Ordinal.omega0_lt_omega_one) ebh_one_lt,
    ⟨s + Ordinal.omega0, Or.inr (Ordinal.isSuccLimit_add s Ordinal.isSuccLimit_omega0), 0, by simp⟩,
    fun n => ?_⟩
  exact lt_trans (lt_of_le_of_lt (hle n) (lt_add_of_pos_right s Ordinal.omega0_pos))
    (lt_add_one _)

theorem ebh_even_bound (f : ℕ → Ordinal.{0}) (hf : ∀ n, f n < Ordinal.omega 1) :
    ∃ β : Ordinal.{0}, β < Ordinal.omega 1 ∧ β ≠ 0 ∧ ¬ IsOddOrdinal β ∧ ∀ n, f n < β := by
  obtain ⟨s, hs, hle⟩ := ebh_bound f hf
  have hpos : (0 : Ordinal.{0}) < s + Ordinal.omega0 :=
    lt_of_le_of_lt (zero_le : (0 : Ordinal.{0}) ≤ s) (lt_add_of_pos_right s Ordinal.omega0_pos)
  refine ⟨s + Ordinal.omega0, ebh_add_lt hs Ordinal.omega0_lt_omega_one, hpos.ne', ?_, fun n => ?_⟩
  · rintro ⟨l, _, k, hk⟩
    have hlim : Order.IsSuccLimit (s + Ordinal.omega0) := Ordinal.isSuccLimit_add s Ordinal.isSuccLimit_omega0
    rw [hk] at hlim
    have hsucc : Order.succ (l + ((2 * k : ℕ) : Ordinal.{0})) = l + ((2 * k + 1 : ℕ) : Ordinal.{0}) := by
      rw [Order.succ_eq_add_one, add_assoc]
      norm_cast
    rw [← hsucc] at hlim
    exact Order.not_isSuccLimit_succ _ hlim
  · exact lt_of_le_of_lt (hle n) (lt_add_of_pos_right s Ordinal.omega0_pos)

theorem ebh_union_mem (S : ℕ → Set ℝ)
    (hS : ∀ n, ∃ α, α < Ordinal.omega 1 ∧ S n ∈ borelHierarchy α) :
    ∃ α, α < Ordinal.omega 1 ∧ (⋃ n, S n) ∈ borelHierarchy α := by
  choose f hf1 hf2 using hS
  obtain ⟨β, hβ1, hβodd, hβ2⟩ := ebh_odd_bound f hf1
  exact ⟨β, hβ1, (ebh_mem_odd hβodd).2 ⟨S, fun n => ⟨f n, hβ2 n, hf2 n⟩, rfl⟩⟩

theorem ebh_inter_mem (S : ℕ → Set ℝ)
    (hS : ∀ n, ∃ α, α < Ordinal.omega 1 ∧ S n ∈ borelHierarchy α) :
    ∃ α, α < Ordinal.omega 1 ∧ (⋂ n, S n) ∈ borelHierarchy α := by
  choose f hf1 hf2 using hS
  obtain ⟨β, hβ1, hβ0, hβodd, hβ2⟩ := ebh_even_bound f hf1
  exact ⟨β, hβ1, (ebh_mem_even hβ0 hβodd).2 ⟨S, fun n => ⟨f n, hβ2 n, hf2 n⟩, rfl⟩⟩

/-! ### Every hierarchy set is Borel; the hierarchy is closed under complements below ω₁ -/

theorem ebh_isBorel (α : Ordinal.{0}) : ∀ A : Set ℝ, A ∈ borelHierarchy α → IsBorel A := by
  refine WellFoundedLT.induction (motive := fun α => ∀ A : Set ℝ, A ∈ borelHierarchy α → IsBorel A) α ?_
  intro α ih A hA
  rcases eq_or_ne α 0 with rfl | hα0
  · have hA' : IsClosed A := by
      rw [ebh_zero] at hA
      exact hA
    exact (IsClosed.isFsigma hA').isBorel
  · by_cases hodd : IsOddOrdinal α
    · rw [ebh_mem_odd hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      exact bsConditions_borelSets.bs3 S fun n => by
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ _ hmem
    · rw [ebh_mem_even hα0 hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      exact bsConditions'_borelSets.bs3' S fun n => by
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ _ hmem

theorem ebh_open_mem {U : Set ℝ} (hU : IsOpen U) :
    ∃ α, α < Ordinal.omega 1 ∧ U ∈ borelHierarchy α := by
  obtain ⟨F, hF, rfl⟩ := isFsigma_of_isOpen_real hU
  exact ⟨1, ebh_one_lt, (ebh_mem_odd ebh_odd_one).2
    ⟨F, fun n => ⟨0, zero_lt_one, ebh_closed_mem 0 (hF n)⟩, rfl⟩⟩

theorem ebh_compl_aux (α : Ordinal.{0}) : α < Ordinal.omega 1 → ∀ A : Set ℝ,
    A ∈ borelHierarchy α → ∃ β, β < Ordinal.omega 1 ∧ univ \ A ∈ borelHierarchy β := by
  refine WellFoundedLT.induction
    (motive := fun α => α < Ordinal.omega 1 → ∀ A : Set ℝ, A ∈ borelHierarchy α →
      ∃ β, β < Ordinal.omega 1 ∧ univ \ A ∈ borelHierarchy β) α ?_
  intro α ih hα A hA
  rcases eq_or_ne α 0 with rfl | hα0
  · have hA' : IsClosed A := by
      rw [ebh_zero] at hA
      exact hA
    have hopen : IsOpen (univ \ A) := by
      rw [← compl_eq_univ_sdiff]
      exact hA'.isOpen_compl
    exact ebh_open_mem hopen
  · by_cases hodd : IsOddOrdinal α
    · rw [ebh_mem_odd hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      have hS' : ∀ n, ∃ β, β < Ordinal.omega 1 ∧ univ \ S n ∈ borelHierarchy β := by
        intro n
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ (lt_trans hξ hα) (S n) hmem
      have key : univ \ ⋃ n, S n = ⋂ n, (univ \ S n) := by
        ext x
        simp
      rw [key]
      exact ebh_inter_mem _ hS'
    · rw [ebh_mem_even hα0 hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      have hS' : ∀ n, ∃ β, β < Ordinal.omega 1 ∧ univ \ S n ∈ borelHierarchy β := by
        intro n
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ (lt_trans hξ hα) (S n) hmem
      have key : univ \ ⋂ n, S n = ⋃ n, (univ \ S n) := by
        ext x
        simp
      rw [key]
      exact ebh_union_mem _ hS'

/-- The union of the hierarchy below ω₁ satisfies (BS1)-(BS3). -/
theorem ebh_bsConditions :
    BSConditions (⋃ (α : Ordinal.{0}) (_ : α < Ordinal.omega 1), borelHierarchy α) := by
  refine ⟨fun U hU => ?_, fun A hA => ?_, fun S hS => ?_⟩
  · obtain ⟨α, hα, hmem⟩ := ebh_open_mem hU
    exact Set.mem_iUnion₂.2 ⟨α, hα, hmem⟩
  · obtain ⟨α, hα, hmem⟩ := Set.mem_iUnion₂.1 hA
    obtain ⟨β, hβ, hmem'⟩ := ebh_compl_aux α hα A hmem
    exact Set.mem_iUnion₂.2 ⟨β, hβ, hmem'⟩
  · have hS' : ∀ n, ∃ α, α < Ordinal.omega 1 ∧ S n ∈ borelHierarchy α := by
      intro n
      obtain ⟨α, hα, hmem⟩ := Set.mem_iUnion₂.1 (hS n)
      exact ⟨α, hα, hmem⟩
    obtain ⟨α, hα, hmem⟩ := ebh_union_mem S hS'
    exact Set.mem_iUnion₂.2 ⟨α, hα, hmem⟩

/-! ### Cardinality helpers -/

theorem ebh_closed_singleton_mem (α : Ordinal.{0}) (x : ℝ) : ({x} : Set ℝ) ∈ borelHierarchy α :=
  ebh_closed_mem α isClosed_singleton

theorem ebh_card_isBorel_le : Cardinal.mk {A : Set ℝ | IsBorel A} ≤ Cardinal.continuum := by
  have hbasis : (TopologicalSpace.countableBasis ℝ).Countable := TopologicalSpace.countable_countableBasis ℝ
  have hgen : borel ℝ = MeasurableSpace.generateFrom (TopologicalSpace.countableBasis ℝ) :=
    (TopologicalSpace.isBasis_countableBasis ℝ).borel_eq_generateFrom
  have hset : {A : Set ℝ | IsBorel A} =
      {t | @MeasurableSet ℝ (MeasurableSpace.generateFrom (TopologicalSpace.countableBasis ℝ)) t} := by
    ext A
    rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq, isBorel_iff_measurableSet, hgen]
  rw [hset]
  apply MeasurableSpace.cardinal_measurableSet_le_continuum
  exact (Cardinal.mk_le_aleph0_iff.2 hbasis.to_subtype).trans Cardinal.aleph0_le_continuum

/-- Engelking 1.3.ex.G. The Borel sets of the real line are exactly the union of the families
`𝓕_α` over the countable ordinals `α < ω₁`. -/
theorem borelSets_real_eq_iUnion_borelHierarchy :
    (⋃ (α : Ordinal.{0}) (_ : α < Ordinal.omega 1), borelHierarchy α) = Engelking.borelSets ℝ := by
  apply Set.Subset.antisymm
  · exact Set.iUnion₂_subset fun α _ => fun A hA => ebh_isBorel α A hA
  · exact borelSets_subset ebh_bsConditions

/-- Engelking 1.3.ex.G. For every countable ordinal `α`, the family `𝓕_α` has cardinality `𝔠`. -/
theorem card_borelHierarchy_eq_continuum {α : Ordinal.{0}} (_hα : α < Ordinal.omega 1) :
    Cardinal.mk (borelHierarchy α) = Cardinal.continuum := by
  apply le_antisymm
  · calc Cardinal.mk (borelHierarchy α) ≤ Cardinal.mk {A : Set ℝ | IsBorel A} :=
          Cardinal.mk_le_mk_of_subset (fun A hA => ebh_isBorel α A hA)
      _ ≤ Cardinal.continuum := ebh_card_isBorel_le
  · rw [← Cardinal.mk_real]
    have hinj : Function.Injective
        (fun x : ℝ => (⟨{x}, ebh_closed_singleton_mem α x⟩ : borelHierarchy α)) := by
      intro x y h
      exact Set.singleton_injective (congrArg Subtype.val h)
    exact Cardinal.mk_le_of_injective hinj

/-- Engelking 1.3.ex.G. The real line has a subset that is not a Borel set. -/
theorem exists_not_isBorel_real : ∃ A : Set ℝ, ¬ Engelking.IsBorel A := by
  by_contra h
  have hall : ∀ A : Set ℝ, IsBorel A := fun A => by
    by_contra hA
    exact h ⟨A, hA⟩
  have hsub : (univ : Set (Set ℝ)) ⊆ {A | IsBorel A} := fun A _ => hall A
  have h1 : Cardinal.mk (Set ℝ) ≤ Cardinal.continuum := by
    have := Cardinal.mk_le_mk_of_subset hsub
    rw [Cardinal.mk_univ] at this
    exact this.trans ebh_card_isBorel_le
  rw [Cardinal.mk_set, Cardinal.mk_real] at h1
  exact absurd h1 (not_le.2 (Cardinal.cantor _))

end Engelking
