/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ClopenBox
public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Connectedness

/-!
# A hereditarily Lindelöf space failing the D-space property

We read Moore's circle power through disjoint open sets indexed by clopens of Cantor space.
The rows can be modified locally at finitely many ranks near each earlier point. All rows
admitting such a description belong to the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingSupports

/-- Codes form a Cantor space. -/
abbrev Code := (ℕ × Bool × ℕ) → Bool

/-- Labels are pairs of a rank and a code. -/
abbrev Label := Ω × Code

/-- A countable list of all clopen subsets of code space. -/
def basic : ℕ → Clopens Code :=
  let : Countable (Clopens Code) := Clopens.countable_iff_secondCountable.mpr inferInstance
  (exists_surjective_nat (Clopens Code)).choose

theorem basic_surjective : Function.Surjective basic := by
  let : Countable (Clopens Code) := Clopens.countable_iff_secondCountable.mpr inferInstance
  exact (exists_surjective_nat (Clopens Code)).choose_spec

/-! ### Reading Moore's colouring -/

/-- Disjoint nonempty open sets in the circle. -/
def patch : ℕ → Set UnitAddCircle :=
  (exists_seq_infinite_isOpen_pairwise_disjoint UnitAddCircle).choose

private theorem patch_spec : (∀ n, (patch n).Infinite) ∧ (∀ n, IsOpen (patch n)) ∧
    Pairwise (Function.onFun Disjoint patch) :=
  (exists_seq_infinite_isOpen_pairwise_disjoint UnitAddCircle).choose_spec

open Classical in
/-- Decode the circle value as the indicator of a clopen. -/
def read (w : UnitAddCircle) (q : Code) : Bool :=
  decide (∃ n, w ∈ patch n ∧ q ∈ basic n)

open Classical in
private theorem read_patch {w : UnitAddCircle} {n : ℕ} (hw : w ∈ patch n) (q : Code) :
    read w q = decide (q ∈ basic n) := by
  apply Bool.eq_iff_iff.mpr
  simp only [read, decide_eq_true_eq]
  refine ⟨?_, fun h ↦ ⟨n, hw, h⟩⟩
  rintro ⟨m, hm, h⟩
  have he : m = n := patch_spec.2.2.eq (not_disjoint_iff.mpr ⟨w, hm, hw⟩)
  rwa [← he]

private theorem continuous_read (w : UnitAddCircle) : Continuous (read w) := by
  classical
  by_cases h : ∃ n, w ∈ patch n
  · obtain ⟨n, hn⟩ := h
    rw [show read w = _ from funext (read_patch hn)]
    apply (continuous_bool_rng true).mpr
    convert (basic n).isClopen' using 1
    ext q
    simp; rfl
  have he : read w = fun _ ↦ false := by
    ext q
    simp [read, show ¬∃ n, w ∈ patch n ∧ q ∈ basic n from
      fun ⟨n, hn, _⟩ ↦ h ⟨n, hn⟩]
  rw [he]
  exact continuous_const

/-- Moore's independent family. -/
def z : Ω → UnitAddCircle := exists_linearIndependent_omegaOne.choose

private theorem hz : LinearIndependent ℤ z := exists_linearIndependent_omegaOne.choose_spec

/-- The oscillation colouring. -/
abbrev c := osc OmegaOne.coherentSeq lowerTrace

private theorem hc : OscHypothesis c :=
  oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms

/-- The unmodified row. -/
def base (γ : Ω) (d : Label) : Bool := read (point z c γ d.1) d.2

private abbrev Source := MooreSpace z c

variable {m : ℕ}

/-- A tuple of labels admits a given pattern if one clopen per rank realizes it. -/
private def Possible (t : Fin m → Label) (p : Fin m → Bool) : Prop :=
  ∃ n : Ω → ℕ, ∀ i, (t i).2 ∈ basic (n (t i).1) ↔ p i = true

private def matchSet (t : Fin m → Label) (p : Fin m → Bool) : Set Source :=
  interior {x | ∀ i, base x.toΩ (t i) = p i}

private theorem match_of_patch {t : Fin m → Label} {p : Fin m → Bool} {n : Ω → ℕ}
    (hn : ∀ i, (t i).2 ∈ basic (n (t i).1) ↔ p i = true)
    (γ : Ω) (h : ∀ i, point z c γ (t i).1 ∈ patch (n (t i).1)) :
    (⟨γ⟩ : Source) ∈ matchSet t p := by
  let V (i : Fin m) := {x : Source | point z c x.toΩ (t i).1 ∈ patch (n (t i).1)}
  have ho (i) : IsOpen (V i) :=
    (patch_spec.2.1 _).preimage ((continuous_apply (t i).1).comp
      (isInducing_embed z c).continuous)
  refine mem_interior.mpr ⟨⋂ i, V i, ?_, isOpen_iInter_of_finite ho, mem_iInter.mpr h⟩
  intro x hx i
  classical
  apply Bool.eq_iff_iff.mpr
  rw [base, read_patch (show point z c x.toΩ (t i).1 ∈ _ from mem_iInter.mp hx i),
    decide_eq_true_eq, hn]

/-- A finite interpolation problem reduces to a single uniform Kronecker bound. -/
private theorem uniform_match {t : Fin m → Label} {p : Fin m → Bool} (hp : Possible t p) :
    ∃ (k N : ℕ) (a : Fin k → Ω), (∀ i, ∃ j, a i = (t j).1) ∧
      ∀ b : Fin (N + 1) → Ω, (∀ i j, a i < b j) →
        (∀ i j, c (a i) (b j) = c (a i) (b 0) + (j : ℕ)) →
          ∃ j, (⟨b j⟩ : Source) ∈ matchSet t p := by
  obtain ⟨n, hn⟩ := hp
  let S := range fun i ↦ (t i).1
  have : Finite S := (finite_range _).to_subtype
  obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin S
  let a (i : Fin k) := (e.symm i).val
  have hai : Function.Injective a := Subtype.val_injective.comp e.symm.injective
  have hne (i) := (patch_spec.1 (n (a i))).nonempty
  choose v hv using hne
  obtain ⟨N, hN⟩ := uniformKronecker k (z ∘ a) (hz.comp _ hai)
    (Set.pi univ (fun i ↦ patch (n (a i)))) (isOpen_set_pi (toFinite _)
      fun _ _ ↦ patch_spec.2.1 _) ⟨v, fun i _ ↦ hv i⟩
  refine ⟨k, N, a, ?_, fun b hlt he ↦ ?_⟩
  · intro i
    obtain ⟨j, hj⟩ := (e.symm i).property
    exact ⟨j, hj.symm⟩
  obtain ⟨l, hl, h⟩ := hN (fun i ↦ (c (a i) (b 0) + 1) • z (a i))
  let j : Fin (N + 1) := ⟨l, Nat.lt_succ_of_le hl⟩
  refine ⟨j, match_of_patch hn _ (fun i ↦ ?_)⟩
  obtain ⟨u, hu⟩ : ∃ u, a u = (t i).1 :=
    ⟨e ⟨_, mem_range_self i⟩, by simp [a]⟩
  rw [← hu]
  have hh := h u trivial
  simp only [Pi.add_apply, Pi.smul_apply, Function.comp_apply] at hh
  simp only [point, ite_eq_left (hlt u j), he u j]
  rwa [add_right_comm, add_nsmul]

private def Large (F : Set (Fin m → Label)) : Prop :=
  ∀ ξ : Ω, ∃ t ∈ F, ∀ i, ξ < (t i).1

private theorem match_bound (F : Set (Fin m → Label)) (p : Fin m → Bool) (h : Large F)
    (hp : ∀ t ∈ F, Possible t p) :
    ∃ δ, ∀ γ : Ω, δ < γ → ∃ t ∈ F, (⟨γ⟩ : Source) ∈ matchSet t p := by
  choose t ht hlt using h
  choose k N a ha hmatch using fun ξ ↦ uniform_match (hp _ (ht ξ))
  obtain ⟨k₀, hS⟩ := exists_not_bddAbove_fiber (S := univ) not_bddAbove_univ k
  obtain ⟨N₀, hT⟩ := exists_not_bddAbove_fiber hS N
  let S := (univ ∩ k ⁻¹' {k₀}) ∩ N ⁻¹' {N₀}
  let A := {u : Fin k₀ → Ω | ∃ t' ∈ F, (∀ i, ∃ j, u i = (t' j).1) ∧
    ∀ b : Fin (N₀ + 1) → Ω, (∀ i j, u i < b j) →
      (∀ i j, c (u i) (b j) = c (u i) (b 0) + (j : ℕ)) →
        ∃ j, (⟨b j⟩ : Source) ∈ matchSet t' p}
  have hA (ξ) : ∃ u ∈ A, ∀ i, ξ < u i := by
    obtain ⟨η, hη, hξη⟩ := not_bddAbove_iff.mp hT ξ
    have he₁ : k η = k₀ := hη.1.2
    have he₂ : N η = N₀ := hη.2
    subst k₀ N₀
    refine ⟨a η, ⟨t η, ht η, ha η, hmatch η⟩, fun i ↦ ?_⟩
    obtain ⟨j, hj⟩ := ha η i
    exact hj.symm ▸ hξη.trans (hlt η j)
  by_contra! hbad
  let B := {γ : Ω | ∀ t ∈ F, (⟨γ⟩ : Source) ∉ matchSet t p}
  have hB (δ) : ∃ b ∈ B, δ < b := by
    obtain ⟨γ, hγ, he⟩ := hbad δ
    exact ⟨γ, he, hγ⟩
  obtain ⟨u, ⟨t', ht', _, hhit⟩, b, hb, hlt', he⟩ := hc k₀ A B hA hB N₀
  obtain ⟨j, hj⟩ := hhit b hlt' he
  exact hb j _ ht' hj

private theorem countable_matches (F : Set (Fin m → Label)) (p : Fin m → Bool)
    (hp : ∀ t ∈ F, Possible t p) :
    ∃ (δ : Ω) (S : Set (Fin m → Label)), S.Countable ∧ S ⊆ F ∧
      ((∃ t ∈ F, ∀ i, δ < (t i).1) → ∀ γ : Ω, δ < γ →
        ∃ u ∈ S, ∀ i, base γ (u i) = p i) := by
  by_cases h : Large F
  · have : HereditarilyLindelofSpace Source := hereditarilyLindelofSpace z c hz hc uniformKronecker
    obtain ⟨δ, hδ⟩ := match_bound F p h hp
    obtain ⟨G, hG, he⟩ := eq_open_union_countable (fun t : F ↦ matchSet t.val p)
      (fun _ ↦ isOpen_interior)
    refine ⟨δ, Subtype.val '' G, hG.image _, fun _ ⟨t, _, ht⟩ ↦ ht ▸ t.property,
      fun _ γ hγ ↦ ?_⟩
    obtain ⟨t, ht, hm⟩ := hδ γ hγ
    have hv : (⟨γ⟩ : Source) ∈ ⋃ t ∈ G, matchSet t.val p :=
      he.symm ▸ mem_iUnion.mpr ⟨⟨t, ht⟩, hm⟩
    obtain ⟨u, hu, hh⟩ := mem_iUnion₂.mp hv
    exact ⟨_, mem_image_of_mem _ hu, interior_subset hh⟩
  obtain ⟨δ, hδ⟩ := not_forall.mp h
  exact ⟨δ, ∅, countable_empty, empty_subset _, fun hx ↦ (hδ hx).elim⟩

/-! ### Coding the lower ranks -/

theorem index_exists (α : Ω) : ∃ f : Ω → ℕ, InjOn f (Iio α) := by
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat (Iio α)
  refine ⟨fun β ↦ if h : β < α then g ⟨β, h⟩ else 0, ?_⟩
  intro i hi j hj h
  simp only [dite_eq_left (mem_Iio.mp hi), dite_eq_left (mem_Iio.mp hj)] at h
  exact congrArg Subtype.val (hg h)

/-- Index the slots for a row's earlier ranks by natural numbers. -/
def slot (α : Ω) : Ω → ℕ := (index_exists α).choose

/-- A bit is specified by listing an open set of column codes for it. -/
def Test (a d : Label) (b : Bool) : Prop :=
  ∃ n, a.2 (slot a.1 d.1, b, n) = true ∧ d.2 ∈ basic n

open Classical in
/-- Values outside earlier ranks are zero. -/
def raw (a d : Label) : Bool := decide (d.1 < a.1 ∧ Test a d true)

private theorem above {a d : Label} (h : a.1 ≤ d.1) : raw a d = false := by
  simp [raw, h.not_gt]

/-- On a specified domain both bits must be coded correctly. -/
def Coded (D : Set Label) (a : Label) : Prop :=
  ∀ d ∈ D, ∀ b, Test a d b ↔ raw a d = b

/-- An elementary countable coding criterion. -/
def Local (D : Set Label) (f : Label → Bool) : Prop :=
  ∀ d ∈ D, ∃ n, d.2 ∈ basic n ∧ ∀ e ∈ D, e.1 = d.1 → e.2 ∈ basic n → f e = f d

private theorem coded_local {D : Set Label} {a : Label} (h : Coded D a) :
    Local D (raw a) := by
  intro d hd
  obtain ⟨n, hn, hmem⟩ := (h d hd _).mpr rfl
  exact ⟨n, hmem, fun e he h₁ h₂ ↦ (h e he _).mp ⟨n, h₁.symm ▸ hn, h₂⟩⟩

private theorem realize (α : Ω) (D : Set Label) (hd : ∀ d ∈ D, d.1 < α)
    (f : Label → Bool) (h : Local D f) :
    ∃ a : Label, a.1 = α ∧ Coded D a ∧ EqOn (raw a) f D := by
  classical
  let E (p : ℕ × Bool × ℕ) :=
    ∀ d ∈ D, slot α d.1 = p.1 → d.2 ∈ basic p.2.2 → f d = p.2.1
  let a : Label := (α, fun p ↦ decide (E p))
  have ht (d) (hd' : d ∈ D) (b) : Test a d b ↔ f d = b := by
    constructor
    · rintro ⟨n, hn, hmem⟩
      exact of_decide_eq_true hn d hd' rfl hmem
    intro hb
    obtain ⟨n, hn, hl⟩ := h d hd'
    refine ⟨n, decide_eq_true ?_, hn⟩
    intro e he heq hmem
    exact (hl e he ((index_exists α).choose_spec (hd e he) (hd d hd') heq) hmem).trans hb
  have heq : EqOn (raw a) f D := by
    intro d hD
    apply Bool.eq_iff_iff.mpr
    rw [raw, decide_eq_true_eq, and_iff_right (show d.1 < a.1 from hd d hD), ht d hD]
  exact ⟨a, rfl, fun d hd' b ↦ by rw [ht d hd', heq hd'], heq⟩

/-- Near every earlier row, the changes to the baseline involve just finitely many
ranks. Local tests and comparisons only refer to the specified domain. -/
def Sparse (D : Set Label) (γ : Ω) (f : Label → Bool) : Prop :=
  ∀ b ∈ D, ∃ K : Set Label, K.Finite ∧ K ⊆ D ∧ ∃ T : Set Ω, T.Finite ∧
    ∀ d ∈ D, d.1 ∉ T → EqOn (raw d) (raw b) K → f d = base γ d

/-- One stage of the admission recursion. -/
def step (α : Ω) (prev : ∀ β, β < α → Code → Prop) (q : Code) : Prop :=
  let D := {d : Label | ∃ h : d.1 < α, prev d.1 h d.2}
  Coded D (α, q) ∧ ∃ γ, α ≤ γ ∧ Sparse D γ (raw (α, q))

/-- The admission predicate evaluated at each rank. -/
def admit : Ω → Code → Prop := WellFoundedLT.fix step

/-- A label names a point when it is admitted. -/
def Valid (a : Label) : Prop := admit a.1 a.2

/-- All valid labels below a rank. -/
def earlier (α : Ω) := {d : Label | d.1 < α ∧ Valid d}

theorem valid_iff (a : Label) :
    Valid a ↔ Coded (earlier a.1) a ∧ ∃ γ, a.1 ≤ γ ∧ Sparse (earlier a.1) γ (raw a) := by
  change WellFoundedLT.fix step a.1 a.2 ↔ _
  rw [WellFoundedLT.fix_eq]
  simp only [step, earlier, Valid, admit, exists_prop]

/-- A function satisfying the two admission conditions gives a point. -/
theorem admit_row (α γ : Ω) (h : α ≤ γ) (f : Label → Bool) (hl : Local (earlier α) f)
    (hs : Sparse (earlier α) γ f) :
    ∃ a : Label, a.1 = α ∧ Valid a ∧ EqOn (raw a) f (earlier α) := by
  obtain ⟨a, ha, hc, he⟩ := realize α (earlier α) (fun _ h' ↦ h'.1) f hl
  refine ⟨a, ha, ?_, he⟩
  rw [valid_iff, ha]
  refine ⟨hc, γ, h, fun b hb ↦ ?_⟩
  obtain ⟨K, hk, hk', T, ht, h'⟩ := hs b hb
  exact ⟨K, hk, hk', T, ht, fun d hd hdt he' ↦ (he hd).trans (h' d hd hdt he')⟩

/-- Restriction of a row to an earlier rank is again admitted at that rank. -/
theorem truncate {a : Label} (ha : Valid a) (δ : Ω) (hδ : δ ≤ a.1) :
    ∃ b : Label, b.1 = δ ∧ Valid b ∧ EqOn (raw b) (raw a) (earlier δ) := by
  obtain ⟨hc, γ, hγ, hs⟩ := (valid_iff a).mp ha
  have sub : earlier δ ⊆ earlier a.1 := fun _ h ↦ ⟨h.1.trans_le hδ, h.2⟩
  apply admit_row δ γ (hδ.trans hγ)
  · intro d hd
    obtain ⟨n, hn, h⟩ := coded_local hc d (sub hd)
    exact ⟨n, hn, fun e he ↦ h e (sub he)⟩
  intro b hb
  obtain ⟨K, hk, hsub, T, ht, h⟩ := hs b (sub hb)
  refine ⟨K ∩ earlier δ, hk.inter_of_left _, inter_subset_right, T, ht,
    fun d hd hdt he ↦ h d (sub hd) hdt ?_⟩
  intro e heK
  by_cases hl : e.1 < δ
  · exact he ⟨heK, hl, (hsub heK).2⟩
  rw [above (hd.1.le.trans (not_lt.mp hl)), above (hb.1.le.trans (not_lt.mp hl))]

open Classical in
/-- The point assigned to a label has zeroes at all invalid coordinates. -/
def row (a d : Label) := if Valid d then raw a d else false

/-- All admitted rows, with the subspace topology of the Cantor cube. -/
def points := row '' {a | Valid a}

/-- The space of admitted rows. -/
abbrev Space := ↥points

/-! ### Countable tests below a countable rank -/

/-- The point represented by an admitted label. -/
def pt (a : Label) (ha : Valid a) : Space := ⟨row a, a, ha, rfl⟩

private theorem basic_at {V : Set Space} (ho : IsOpen V) (a : Label) (ha : Valid a)
    (hx : pt a ha ∈ V) :
    ∃ K : Set Label, K.Finite ∧ (∀ d ∈ K, Valid d) ∧
      ∀ b (hb : Valid b), EqOn (raw b) (raw a) K → pt b hb ∈ V := by
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp ho
  rw [← he] at hx ⊢
  obtain ⟨I, f, hf, hsub⟩ := isOpen_pi_iff.mp hw (row a) hx
  refine ⟨(I : Set Label) ∩ {d | Valid d}, I.finite_toSet.inter_of_left _, fun _ hd ↦ hd.2,
    fun b _ h ↦ hsub fun d hd ↦ ?_⟩
  change row b d ∈ f d
  have heq : row b d = row a d := by
    by_cases hv : Valid d
    · simp only [row, hv, ↓reduceIte, h (show d ∈ (I : Set Label) ∩ {d | Valid d}
        from ⟨hd, hv⟩)]
    simp [row, hv]
  rw [heq]
  exact (hf d hd).2

private theorem local_row {a : Label} (ha : Valid a) : Local {d | Valid d} (raw a) := by
  intro d hd
  by_cases h : d.1 < a.1
  · obtain ⟨n, hn, hs⟩ := coded_local ((valid_iff a).mp ha).1 d ⟨h, hd⟩
    exact ⟨n, hn, fun e he hr ↦ hs e ⟨hr.symm ▸ h, he⟩ hr⟩
  obtain ⟨n, hn⟩ := basic_surjective ⊤
  refine ⟨n, by rw [hn]; trivial, fun e _ hr _ ↦ ?_⟩
  rw [above (show a.1 ≤ e.1 by rw [hr]; exact not_lt.mp h), above (not_lt.mp h)]

private abbrev TestIndex := Ω × ℕ × Bool

private def meetTest (u : TestIndex) (a : Label) : Prop :=
  ∀ d, Valid d → d.1 = u.1 → d.2 ∈ basic u.2.1 → raw a d = u.2.2

private def window (T : Set TestIndex) : Set Label := {a | ∀ u ∈ T, meetTest u a}

private def windows (θ : Ω) :=
  window '' {T | T.Finite ∧ T ⊆ Iic θ ×ˢ (univ : Set (ℕ × Bool))}

private theorem countable_windows (θ : Ω) : (windows θ).Countable :=
  (countable_ofPred_finite_subset ((OmegaOne.countable_Iic θ).prod countable_univ)).image _

private theorem windows_mono {θ η : Ω} (h : θ ≤ η) : windows θ ⊆ windows η :=
  image_mono fun _ ht ↦ ⟨ht.1, ht.2.trans (prod_mono (Iic_subset_Iic.mpr h) Subset.rfl)⟩

private theorem window_at (a : Label) (ha : Valid a) (θ : Ω)
    (K : Set Label) (hk : K.Finite) (hv : ∀ d ∈ K, Valid d) (hl : ∀ d ∈ K, d.1 ≤ θ) :
    ∃ P ∈ windows θ, a ∈ P ∧ ∀ b ∈ P, EqOn (raw b) (raw a) K := by
  choose! n hn hs using local_row ha
  let g (d : Label) : TestIndex := (d.1, n d, raw a d)
  refine ⟨window (g '' K), ⟨_, ⟨hk.image _, ?_⟩, rfl⟩, ?_, ?_⟩
  · rintro _ ⟨d, hd, rfl⟩
    exact ⟨hl d hd, trivial⟩
  · rintro _ ⟨d, hd, rfl⟩
    exact hs d (hv d hd)
  exact fun b hb d hd ↦ hb _ (mem_image_of_mem _ hd) d (hv d hd) rfl (hn d (hv d hd))

private theorem possible_row {a : Label} (ha : Valid a) (t : Fin m → Label)
    (hv : ∀ i, Valid (t i)) : Possible t (fun i ↦ raw a (t i)) := by
  classical
  choose n hn hs using fun i ↦ local_row ha (t i) (hv i)
  let S (β : Ω) := Finset.univ.filter fun i ↦ (t i).1 = β ∧ raw a (t i) = true
  let B (β : Ω) : Set Code := ⋃ i ∈ S β, (basic (n i) : Set Code)
  have hcl (β) : IsClopen (B β) :=
    ⟨isClosed_biUnion_finset fun _ _ ↦ (basic _).isClopen'.1,
      isOpen_biUnion fun _ _ ↦ (basic _).isClopen'.2⟩
  choose f hf using fun β ↦ basic_surjective ⟨B β, hcl β⟩
  refine ⟨f, fun i ↦ ?_⟩
  rw [hf]
  change (t i).2 ∈ B _ ↔ _
  refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, rfl, h⟩, hn i⟩⟩
  obtain ⟨j, hj, hmem⟩ := mem_iUnion₂.mp h
  replace hj := (Finset.mem_filter.mp hj).2
  exact (hs j (t i) (hv i) hj.1.symm hmem).trans hj.2

/-! ### Reducing an arbitrary family of open sets -/

private abbrev Family := Set (Set Space)

private def Refines (P : Set Label) (t : Fin m → Label) (p : Fin m → Bool) (V : Set Space) :=
  ∀ a (ha : Valid a), a ∈ P → (∀ i, raw a (t i) = p i) → pt a ha ∈ V

private def Candidates (U : Family) (θ : Ω) (P : Set Label) (Q : Fin m → Set Label)
    (p : Fin m → Bool) : Set (Fin m → Label) :=
  {t | Possible t p ∧ (∀ i, Valid (t i) ∧ θ < (t i).1 ∧ t i ∈ Q i) ∧
     ∃ V ∈ U, Refines P t p V}

/-- A countable subfamily for one root, pattern, and list of restrictions on the
other coordinates. The same conclusion holds with the output bound increased. -/
private theorem one_step (U : Family) (θ : Ω) (P : Set Label) (Q : Fin m → Set Label)
    (p : Fin m → Bool) :
    ∃ (η : Ω) (C : Family), C.Countable ∧ C ⊆ U ∧
      ∀ t ∈ Candidates U θ P Q p, (∀ i, η < (t i).1) →
        ∀ γ : Ω, η < γ → ∃ u ∈ Candidates C θ P Q p,
          ∀ i, (u i).1 ≤ η ∧ base γ (u i) = p i := by
  obtain ⟨δ, S, hs, hsub, hw⟩ := countable_matches (Candidates U θ P Q p) p (fun _ h ↦ h.1)
  have : Countable S := hs.to_subtype
  choose V hv href using fun t : S ↦ (hsub t.property).2.2
  obtain ⟨η, hη⟩ := OmegaOne.bddAbove_of_countable
    ((countable_range (fun ti : S × Fin m ↦ (ti.1.val ti.2).1)).insert δ)
  have hle : δ ≤ η := hη (mem_insert _ _)
  refine ⟨η, range V, countable_range _, range_subset_iff.mpr hv,
    fun t ht hlt γ hγ ↦ ?_⟩
  obtain ⟨u, hu, hm⟩ := hw ⟨t, ht, fun i ↦ hle.trans_lt (hlt i)⟩ γ (hle.trans_lt hγ)
  let v : S := ⟨u, hu⟩
  exact ⟨u, ⟨(hsub hu).1, (hsub hu).2.1, V v, mem_range_self v, href v⟩,
    fun i ↦ ⟨hη (mem_insert_of_mem _ (mem_range_self (v, i))), hm i⟩⟩

private theorem all_steps (U : Family) (θ : Ω) :
    ∃ (η : Ω) (C : Family), θ < η ∧ C.Countable ∧ C ⊆ U ∧
      ∀ (m : ℕ) (P : Set Label), P ∈ windows θ →
        ∀ Q : Fin m → Set Label, (∀ i, Q i ∈ windows θ) →
        ∀ (p : Fin m → Bool) (t : Fin m → Label), t ∈ Candidates U θ P Q p →
        (∀ i, η < (t i).1) → ∀ γ : Ω, η < γ →
          ∃ u ∈ Candidates C θ P Q p, ∀ i, (u i).1 ≤ η ∧ base γ (u i) = p i := by
  have : Countable (windows θ) := (countable_windows θ).to_subtype
  let J := Σ m : ℕ, windows θ × (Fin m → windows θ) × (Fin m → Bool)
  choose e C hc hsub hw using fun j : J ↦ one_step U θ j.2.1.val
    (fun i ↦ (j.2.2.1 i).val) j.2.2.2
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable ((countable_range e).insert θ)
  obtain ⟨η, hη⟩ := exists_gt δ
  refine ⟨η, ⋃ j, C j, (hδ (mem_insert _ _)).trans_lt hη, countable_iUnion hc,
    iUnion_subset hsub, fun m P hp Q hq p t ht hlt γ hγ ↦ ?_⟩
  let j : J := ⟨m, ⟨P, hp⟩, fun i ↦ ⟨Q i, hq i⟩, p⟩
  have hj : e j < η := (hδ (mem_insert_of_mem _ (mem_range_self _))).trans_lt hη
  obtain ⟨u, ⟨hu, hu', V, hv, href⟩, hm⟩ := hw j t ht (fun i ↦ hj.trans (hlt i))
    γ (hj.trans hγ)
  exact ⟨u, ⟨hu, hu', V, mem_iUnion.mpr ⟨j, hv⟩, href⟩,
    fun i ↦ ⟨(hm i).1.trans hj.le, (hm i).2⟩⟩

private theorem reflection (U : Family) :
    ∃ (δ : Ω) (C : Family), ⊥ < δ ∧ C.Countable ∧ C ⊆ U ∧
      ∀ ρ < δ, ∀ (m : ℕ) (P : Set Label), P ∈ windows ρ →
        ∀ Q : Fin m → Set Label, (∀ i, Q i ∈ windows ρ) →
        ∀ (p : Fin m → Bool) (t : Fin m → Label), t ∈ Candidates U ρ P Q p →
        (∀ i, δ ≤ (t i).1) → ∀ γ : Ω, δ < γ →
          ∃ u ∈ Candidates C ρ P Q p, ∀ i, (u i).1 < δ ∧ base γ (u i) = p i := by
  choose e V he hv hsub hw using all_steps U
  let f : ℕ → Ω := Nat.rec ⊥ fun _ a ↦ e a
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ he (f n)
  have hb := OmegaOne.bddAbove_of_countable (countable_range f)
  let δ := ⨆ n, f n
  have hlt (n) : f n < δ :=
    (hf (Nat.lt_succ_self n)).trans_le (le_ciSup hb (n + 1))
  refine ⟨δ, ⋃ n, V (f n), hlt 0, countable_iUnion (fun _ ↦ hv _),
    iUnion_subset fun _ ↦ hsub _, fun ρ hρ m P hp Q hq p t ht ht' γ hγ ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hρ
  have ht'' : t ∈ Candidates U (f n) P Q p :=
    ⟨ht.1, fun i ↦ ⟨(ht.2.1 i).1, (hlt n).trans_le (ht' i), (ht.2.1 i).2.2⟩, ht.2.2⟩
  obtain ⟨u, ⟨hu, hu', W, hW, href⟩, hm⟩ := hw (f n) m P (windows_mono hn.le hp)
    Q (fun i ↦ windows_mono hn.le (hq i)) p t ht''
    (fun i ↦ (hlt (n + 1)).trans_le (ht' i)) γ ((hlt (n + 1)).trans hγ)
  refine ⟨u, ⟨hu, ?_, W, mem_iUnion.mpr ⟨n, hW⟩, href⟩, ?_⟩
  · exact fun i ↦ ⟨(hu' i).1, hn.trans (hu' i).2.1, (hu' i).2.2⟩
  exact fun i ↦ ⟨(hm i).1.trans_lt (hlt (n + 1)), (hm i).2⟩

private theorem protect {a : Label} {δ γ : Ω} (hδ : ⊥ < δ) (ha : δ < a.1)
    (hs : Sparse (earlier a.1) γ (raw a)) (t : Label) (ht : Valid t) (hlt : δ ≤ t.1) :
    ∃ ρ < δ, ∃ Q ∈ windows ρ, t ∈ Q ∧
      ∀ d ∈ Q, Valid d → ρ < d.1 → d.1 < δ → raw a d = base γ d := by
  obtain ⟨b, hb, hvalid, he⟩ := truncate ht δ hlt
  obtain ⟨K, hk, hk', T, ht', h⟩ := hs b ⟨hb.symm ▸ ha, hvalid⟩
  let R := K ∩ earlier δ
  have hr : R.Finite := hk.inter_of_left _
  obtain ⟨ρ, hρ, hbound⟩ := OmegaOne.exists_lt_forall_le_of_finite hδ
    ((hr.image Prod.fst).union (ht'.inter_of_left (Iio δ))) (by
      rintro _ (⟨e, he', rfl⟩ | he')
      · exact he'.2.1
      exact he'.2)
  obtain ⟨Q, hq, htq, htest⟩ := window_at t ht ρ R hr (fun _ e ↦ e.2.2)
    (fun _ e ↦ hbound _ (Or.inl (mem_image_of_mem _ e)))
  refine ⟨ρ, hρ, Q, hq, htq, fun d hd hv hρd hdδ ↦ ?_⟩
  refine h d ⟨hdδ.trans ha, hv⟩
    (fun hdt ↦ hρd.not_ge (hbound d.1 (Or.inr ⟨hdt, hdδ⟩))) ?_
  intro e heK
  by_cases hlt' : e.1 < δ
  · have hev : e ∈ earlier δ := ⟨hlt', (hk' heK).2⟩
    exact (htest d hd ⟨heK, hev⟩).trans (he hev).symm
  have hle : δ ≤ e.1 := not_lt.mp hlt'
  rw [above (hdδ.le.trans hle), above (hb.le.trans hle)]

private theorem enumerate {S : Set Label} (hs : S.Finite) :
    ∃ (k : ℕ) (t : Fin k → Label), range t = S := by
  have : Fintype S := hs.fintype
  let e := (Fintype.equivFin S).symm
  exact ⟨_, fun i ↦ (e i).val, Set.ext fun d ↦
    ⟨fun ⟨i, he⟩ ↦ he ▸ (e i).property,
      fun hd ↦ ⟨e.symm ⟨d, hd⟩, by simp⟩⟩⟩

private theorem low_part (U : Family) (ho : ∀ V ∈ U, IsOpen V) (δ : Ω) :
    ∃ C ⊆ U, C.Countable ∧ ∀ a (ha : Valid a), a.1 ≤ δ →
      pt a ha ∈ ⋃₀ U → pt a ha ∈ ⋃₀ C := by
  let T := {P ∈ windows δ | ∃ V ∈ U, ∀ a (ha : Valid a), a.1 ≤ δ → a ∈ P → pt a ha ∈ V}
  have : Countable T := ((countable_windows δ).mono
    (show T ⊆ windows δ from fun _ h ↦ h.1)).to_subtype
  choose V hv hsub using fun P : T ↦ P.property.2
  refine ⟨range V, range_subset_iff.mpr hv, countable_range _, fun a ha hle hx ↦ ?_⟩
  obtain ⟨W, hw, hxw⟩ := hx
  obtain ⟨K, hk, hvk, h⟩ := basic_at (ho W hw) a ha hxw
  obtain ⟨P, hp, hap, he⟩ := window_at a ha δ (K ∩ earlier δ) (hk.inter_of_left _)
    (fun _ hd ↦ hd.2.2) (fun _ hd ↦ hd.2.1.le)
  have hpt : P ∈ T := by
    refine ⟨hp, W, hw, fun b hb hl hbp ↦ h b hb fun d hd ↦ ?_⟩
    by_cases hl' : d.1 < δ
    · exact he b hbp ⟨hd, hl', hvk _ hd⟩
    rw [above (hl.trans (not_lt.mp hl')), above (hle.trans (not_lt.mp hl'))]
  let q : T := ⟨P, hpt⟩
  exact ⟨V q, mem_range_self q, hsub q a ha hle hap⟩

/-- The finite tests of an arbitrary open family reduce to countably many of its
members. At high ranks the extra negative or positive tests can be moved below
a common bound without disturbing the required values. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace Space := by
  apply hereditarilyLindelofSpace_iff_countable_sUnion.mpr
  intro U ho
  obtain ⟨δ, C, hd, hc, hcu, href⟩ := reflection U
  obtain ⟨D, hdu, hD, hlow⟩ := low_part U ho δ
  refine ⟨C ∪ D, union_subset hcu hdu, hc.union hD,
    subset_antisymm (sUnion_mono (union_subset hcu hdu)) ?_⟩
  rintro ⟨_, a, ha, rfl⟩ hx
  change Valid a at ha
  change pt a ha ∈ ⋃₀ U at hx
  rcases le_or_gt a.1 δ with hl | hl
  · exact sUnion_mono subset_union_right (hlow a ha hl hx)
  obtain ⟨V, hv, hxv⟩ := hx
  obtain ⟨K, hk, hvk, h⟩ := basic_at (ho V hv) a ha hxv
  obtain ⟨_, γ, hγ, hs⟩ := (valid_iff a).mp ha
  obtain ⟨k, t, ht⟩ := enumerate (S := K \ earlier δ) hk.sdiff
  have ht' (i) : t i ∈ K \ earlier δ := ht ▸ mem_range_self i
  have htv (i) := hvk _ (ht' i).1
  have hlt (i) : δ ≤ (t i).1 := le_of_not_gt fun h' ↦ (ht' i).2 ⟨h', htv i⟩
  choose r hr Q hq htq hprotect using fun i ↦ protect hd hl hs (t i) (htv i) (hlt i)
  let R := K ∩ earlier δ
  have hr' : R.Finite := hk.inter_of_left _
  obtain ⟨ρ, hρ, hbound⟩ := OmegaOne.exists_lt_forall_le_of_finite hd
    ((hr'.image Prod.fst).union (finite_range r)) (by
      rintro _ (⟨e, he, rfl⟩ | ⟨i, rfl⟩)
      · exact he.2.1
      exact hr i)
  obtain ⟨P, hp, hap, he⟩ := window_at a ha ρ R hr' (fun _ e ↦ e.2.2)
    (fun _ e ↦ hbound _ (Or.inl (mem_image_of_mem _ e)))
  let p (i) := raw a (t i)
  have htC : t ∈ Candidates U ρ P Q p := by
    refine ⟨possible_row ha t htv, fun i ↦ ⟨htv i, hρ.trans_le (hlt i), htq i⟩,
      V, hv, fun b hb hbp hm ↦ h b hb fun d hdk ↦ ?_⟩
    by_cases hd' : d ∈ earlier δ
    · exact he b hbp ⟨hdk, hd'⟩
    obtain ⟨i, rfl⟩ := (show d ∈ range t from ht.symm ▸
      (show d ∈ K \ earlier δ from ⟨hdk, hd'⟩))
    exact hm i
  have hrle (i) : r i ≤ ρ := hbound _ (Or.inr (mem_range_self i))
  obtain ⟨u, ⟨_, hu, W, hw, hw'⟩, hhit⟩ := href ρ hρ k P hp Q
    (fun i ↦ windows_mono (hrle i) (hq i)) p t htC hlt γ (hl.trans_le hγ)
  refine ⟨W, Or.inl hw, hw' a ha hap fun i ↦ ?_⟩
  exact (hprotect i _ (hu i).2.2 (hu i).1 ((hrle i).trans_lt (hu i).2.1)
    (hhit i).1).trans (hhit i).2

/-! ### Local changes around a closed discrete subset -/

private theorem represented (x : Space) : ∃ a, Valid a ∧ row a = x.val := x.property

private def rep (x : Space) : Label := (represented x).choose

private theorem rep_valid (x : Space) : Valid (rep x) := (represented x).choose_spec.1

private theorem rep_eq (x : Space) : pt (rep x) (rep_valid x) = x :=
  Subtype.ext (represented x).choose_spec.2

/-- Extend the rank of the selected label on a closed discrete set by a locally constant
function on the whole space. -/
private theorem constant_patches {D : Set Space} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ g : Space → Ω, (∀ x ∈ D, g x = (rep x).1) ∧
      ∀ x, ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, g y = g x := by
  classical
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  have : ZeroDimensionalSpace Space := zeroDimensionalSpace_of_isInducing
    Topology.IsInducing.subtypeVal
  have hu : UltraparacompactSpace Space := ultra_of_zero_lindelof
  let U := {V : Set Space | IsOpen V ∧ ∃ ξ : Ω, ∀ x ∈ D, x ∈ V → (rep x).1 = ξ}
  have hcov : ⋃₀ U = univ := by
    apply univ_subset_iff.mp
    intro x _
    by_cases hx : x ∈ D
    · obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
      have hmem : x ∈ V ∩ D := he.symm ▸ mem_singleton x
      refine ⟨V, ⟨hv, (rep x).1, fun y hy hyv ↦ ?_⟩, hmem.1⟩
      exact congrArg (fun z ↦ (rep z).1)
        (mem_singleton_iff.mp (he ▸ (show y ∈ V ∩ D from ⟨hyv, hy⟩)))
    exact ⟨Dᶜ, ⟨hc.isOpen_compl, ⊥, fun _ hy h ↦ (h hy).elim⟩, hx⟩
  obtain ⟨V, hv, hdisj⟩ := hu.refineCover U (fun _ h ↦ h.1) hcov
  have pick (x : Space) : ∃ W ∈ V 0, x ∈ W :=
    mem_sUnion.mp (show x ∈ ⋃₀ V 0 by rw [(hv 0).cover]; trivial)
  choose W hw hx using pick
  have exists_rank (A : Set Space) (ha : A ∈ V 0) : ∃ ξ : Ω, ∀ x ∈ D, x ∈ A → (rep x).1 = ξ := by
    obtain ⟨B, hB, hsub⟩ := (hv 0).refines A ha
    obtain ⟨ξ, hξ⟩ := hB.2
    exact ⟨ξ, fun x h h' ↦ hξ x h (hsub h')⟩
  choose! r hr using exists_rank
  refine ⟨fun x ↦ r (W x), fun x h ↦ (hr _ (hw x) x h (hx x)).symm,
    fun x ↦ ⟨W x, (hv 0).isOpen _ (hw x), hx x, fun y hy ↦ ?_⟩⟩
  exact congrArg r (hdisj y (show W y ∈ {v ∈ V 0 | y ∈ v} from ⟨hw y, hx y⟩) ⟨hw x, hy⟩)

/-- An open neighbourhood in a fixed rank pulls back to a neighbourhood of its code. -/
private theorem fibre_open (d : Label) (hd : Valid d) (W : Set Space) (ho : IsOpen W)
    (hx : pt d hd ∈ W) :
    ∃ V : Set Code, IsOpen V ∧ d.2 ∈ V ∧
      ∀ e (he : Valid e), e.1 = d.1 → e.2 ∈ V → pt e he ∈ W := by
  classical
  obtain ⟨K, hk, hv, h⟩ := basic_at ho d hd hx
  let I := K ∩ earlier d.1
  have hi : I.Finite := hk.inter_of_left _
  have aux (u) (hu : u ∈ I) :
      ∃ n, d.2 (slot d.1 u.1, raw d u, n) = true ∧ u.2 ∈ basic n :=
    (((valid_iff d).mp hd).1 u hu.2 _).mpr rfl
  choose! n hn hmem using aux
  let A (u : Label) := {q : Code | q (slot d.1 u.1, raw d u, n u) = true}
  have ha (u) : IsOpen (A u) := by
    have hf : Continuous (fun q : Code ↦ q (slot d.1 u.1, raw d u, n u)) := continuous_apply _
    exact (isOpen_discrete ({true} : Set Bool)).preimage hf
  refine ⟨⋂ u ∈ hi.toFinset, A u, isOpen_biInter_finset (fun u _ ↦ ha u),
    mem_iInter₂.mpr (fun u hu ↦ hn u (hi.mem_toFinset.mp hu)),
    fun e he hr he' ↦ h e he fun u hu ↦ ?_⟩
  by_cases hlt : u.1 < d.1
  · have hui : u ∈ I := ⟨hu, hlt, hv u hu⟩
    refine (((valid_iff e).mp he).1 u ⟨hr.symm ▸ hlt, hv u hu⟩ _).mp
      ⟨n u, ?_, hmem u hui⟩
    rw [hr]
    exact mem_iInter₂.mp he' u (hi.mem_toFinset.mpr hui)
  rw [above (hr.le.trans (not_lt.mp hlt)), above (not_lt.mp hlt)]

private theorem agree_near_code (γ : Ω) (d : Label) (hd : Valid d)
    (W : Set Space) (ho : IsOpen W) (hx : pt d hd ∈ W) :
    ∃ n, d.2 ∈ basic n ∧ ∀ e (he : Valid e), e.1 = d.1 → e.2 ∈ basic n →
      pt e he ∈ W ∧ base γ e = base γ d := by
  obtain ⟨V, hv, hdv, hsub⟩ := fibre_open d hd W ho hx
  let B := (read (point z c γ d.1)) ⁻¹' {base γ d}
  have hb : IsOpen B := (isOpen_discrete _).preimage (continuous_read _)
  have hd' : d.2 ∈ V ∩ B := ⟨hdv, rfl⟩
  obtain ⟨A, ha, hda, hasub⟩ :=
    isTopologicalBasis_isClopen.exists_subset_of_mem_open hd' (hv.inter hb)
  obtain ⟨n, hn⟩ := basic_surjective ⟨A, ha⟩
  refine ⟨n, ?_⟩
  rw [hn]
  refine ⟨hda, fun e he he' heA ↦ ⟨hsub e he he' (hasub heA).1, ?_⟩⟩
  rw [base, he']
  exact (hasub heA).2

open Classical in
private def changeAt (g : Space → Ω) (γ : Ω) (d : Label) : Bool :=
  if hd : Valid d then
    if g (pt d hd) = d.1 then true else base γ d
  else false

private theorem diagonal {D : Set Space} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ a, Valid a ∧ ∀ x ∈ D, row a (rep x) = true := by
  classical
  have : HereditarilyLindelofSpace Space := hereditarilyLindelof
  obtain ⟨g, hg, hpatch⟩ := constant_patches hc hd
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    ((hc.isLindelof.countable_of_isDiscrete hd).image (fun x ↦ (rep x).1))
  obtain ⟨α, hα⟩ := exists_gt β
  have hl : Local (earlier α) (changeAt g α) := by
    intro d hd'
    obtain ⟨W, hw, hx, h⟩ := hpatch (pt d hd'.2)
    obtain ⟨n, hn, hs⟩ := agree_near_code α d hd'.2 W hw hx
    refine ⟨n, hn, fun e he hr he' ↦ ?_⟩
    obtain ⟨hmem, heq⟩ := hs e he.2 hr he'
    simp only [changeAt, dite_eq_left he.2, dite_eq_left hd'.2, h _ hmem, heq, hr]
  have hs : Sparse (earlier α) α (changeAt g α) := by
    intro b hb
    obtain ⟨W, hw, hx, h⟩ := hpatch (pt b hb.2)
    obtain ⟨K, hk, hv, he⟩ := basic_at hw b hb.2 hx
    refine ⟨K ∩ earlier α, hk.inter_of_left _, inter_subset_right, {g (pt b hb.2)},
      finite_singleton _, fun d hd' hdt heq ↦ ?_⟩
    have he' : EqOn (raw d) (raw b) K := by
      intro u hu
      by_cases hlt : u.1 < α
      · exact heq ⟨hu, hlt, hv u hu⟩
      rw [above (hd'.1.le.trans (not_lt.mp hlt)), above (hb.1.le.trans (not_lt.mp hlt))]
    have hn : g (pt d hd'.2) ≠ d.1 := fun he'' ↦ hdt
      (mem_singleton_iff.mpr (he''.symm.trans (h _ (he _ hd'.2 he'))))
    simp only [changeAt, dite_eq_left hd'.2, ite_eq_right hn]
  obtain ⟨a, _, hv, he⟩ := admit_row α α le_rfl _ hl hs
  refine ⟨a, hv, fun x hx ↦ ?_⟩
  have he' : rep x ∈ earlier α :=
    ⟨(hβ (mem_image_of_mem _ hx)).trans_lt hα, rep_valid x⟩
  simp only [row, rep_valid, ↓reduceIte, he he', changeAt, rep_eq, hg x hx, dite_true]

/-- The neighbourhood requiring the point's own coordinate to vanish admits
no closed discrete kernel. -/
theorem not_vanDouwenDSpace : ¬VanDouwenDSpace Space := by
  intro h
  let N (x : Space) := {y : Space | y.val (rep x) ≠ true}
  have hN (x) : x ∈ N x ∧ IsOpen (N x) := by
    constructor
    · intro hx
      have he : row (rep x) (rep x) = true := by
        rw [show row (rep x) = x.val from (represented x).choose_spec.2]
        exact hx
      simp only [row, rep_valid, ↓reduceIte, above le_rfl, Bool.false_eq_true] at he
    · have hf : Continuous (fun y : Space ↦ y.val (rep x)) :=
        (continuous_apply (rep x)).comp continuous_subtypeVal
      exact (isOpen_discrete ({true}ᶜ : Set Bool)).preimage hf
  obtain ⟨D, hc, hd, hcov⟩ := h N hN
  obtain ⟨a, ha, he⟩ := diagonal hc hd
  obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp
    (show pt a ha ∈ ⋃ x ∈ D, N x by rw [hcov]; trivial)
  exact hm (he x hx)

/-- The empty set already yields a label. -/
theorem nonempty : Nonempty Space := by
  obtain ⟨a, ha, _⟩ := diagonal isClosed_empty finite_empty.isDiscrete
  exact ⟨pt a ha⟩

/-- Applying the diagonal construction to one point gives a second one. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨x⟩ := nonempty
  obtain ⟨a, ha, he⟩ := diagonal isClosed_singleton (finite_singleton x).isDiscrete
  refine ⟨x, pt a ha, fun h ↦ ?_⟩
  have hm : row (rep x) (rep x) = true := by
    have hrow : row (rep x) = row a := congrArg Subtype.val ((rep_eq x).trans h)
    rw [hrow]
    exact he x (mem_singleton _)
  simp only [row, rep_valid, ↓reduceIte, above le_rfl, Bool.false_eq_true] at hm

/-- A clopen base is inherited from the Cantor cube. -/
theorem zeroDimensional : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

end TopologyByExample.OscillatingSupports
