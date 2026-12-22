/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairPatterns
public import TopologyByExample.Spaces.OmegaOne

/-!
# Meeting all requests along the first uncountable ordinal

The continuum hypothesis supplies the enumeration. Each initial segment
is countable, so at each step a common refinement is available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.GammaPair

/-! ### Coding open families -/

open TopologicalSpace SelectionPrinciples

/-- A tile codes a finite union of basic open sets. -/
abbrev Tile := Finset ↥(countableBasis Bits)

/-- The open set coded by a tile. -/
def Tile.region (t : Tile) : Set Bits := ⋃ U ∈ t, U.val

theorem Tile.isOpen (t : Tile) : IsOpen t.region :=
  isOpen_iUnion fun U ↦ isOpen_iUnion fun _ ↦ isOpen_of_mem_countableBasis U.property

theorem exists_tile {s V : Set Bits} (hs : s.Finite) (h : s ⊆ V) (ho : IsOpen V) :
    ∃ t : Tile, s ⊆ t.region ∧ t.region ⊆ V := by
  classical
  have : ∀ x : s, ∃ U : countableBasis Bits, x.val ∈ U.val ∧ U.val ⊆ V := by
    intro x
    obtain ⟨U, hU, hx, hV⟩ :=
      (isBasis_countableBasis Bits).exists_subset_of_mem_open (h x.property) ho
    exact ⟨⟨U, hU⟩, hx, hV⟩
  choose U hU hsU using this
  let := hs.fintype
  refine ⟨Finset.univ.image U, fun x hx ↦ ?_, ?_⟩
  · exact mem_biUnion (Finset.mem_image_of_mem U (Finset.mem_univ ⟨x, hx⟩)) (hU ⟨x, hx⟩)
  apply iUnion₂_subset
  intro B hB
  obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hB
  exact hsU x

/-- Every finite subset can be caught in a single tile of the family. -/
def Catches (U : Set Tile) (S : Set Bits) : Prop :=
  ∀ s : Set Bits, s.Finite → s ⊆ S → ∃ t ∈ U, s ⊆ t.region

/-- Some sequence in the family eventually contains every point of the space. -/
def Selects (U : Set Tile) (S : Set Bits) : Prop :=
  ∃ t : ℕ → Tile, (∀ n, t n ∈ U) ∧ ∀ x ∈ S, ∀ᶠ n in atTop, x ∈ (t n).region

/-- The selection test can be restricted to subfamilies of the countable tile family. -/
theorem gerlitsNagy_of_tiles {S : Set Bits} (h : ∀ U, Catches U S → Selects U S) :
    GerlitsNagy S := by
  apply selectionS1_of_omegaGamma
  intro 𝒰 h𝒰
  let U := {t : Tile | ∃ W ∈ 𝒰, (Subtype.val ⁻¹' t.region : Set S) ⊆ W}
  have hc : Catches U S := by
    intro s hs hsS
    have hf : (Subtype.val ⁻¹' s : Set S).Finite := hs.preimage Subtype.val_injective.injOn
    obtain ⟨W, hW, hsub⟩ := h𝒰.2.finite_subset hf.toFinset
    rw [hf.coe_toFinset] at hsub
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp (h𝒰.1.isOpen _ hW)
    have hsv : s ⊆ V := fun x hx ↦ hsub (show (⟨x, hsS hx⟩ : S) ∈ Subtype.val ⁻¹' s from hx)
    obtain ⟨t, ht, htv⟩ := exists_tile hs hsv hV
    exact ⟨t, ⟨_, hW, preimage_mono htv⟩, ht⟩
  obtain ⟨t, ht, he⟩ := h U hc
  choose W hW hs using ht
  refine ⟨range W, range_subset_iff.mpr hW, range_mem_gammaCovers_of_eventually _
    (fun n ↦ h𝒰.1.isOpen _ (hW n)) (fun n hn ↦ h𝒰.1.not_univ (hn ▸ hW n)) ?_⟩
  intro x
  exact (he x.val x.property).mono fun n hn ↦ hs n hn

/-! ### One selection step -/

private theorem controls_prefix {V : Set Bits} (ho : IsOpen V) {x : Bits} (hx : x ∈ V) :
    ∀ᶠ m : ℕ in atTop, ∀ y : Bits, (∀ i < m, y i = x i) → y ∈ V := by
  have h := ho.mem_nhds hx
  rw [nhds_pi, mem_pi'] at h
  obtain ⟨s, U, hu, hs⟩ := h
  filter_upwards [eventually_gt_atTop (s.sup id)] with m hm y hy
  apply hs
  intro i hi
  rw [hy i ((Finset.le_sup (f := id) hi).trans_lt hm)]
  exact mem_of_mem_nhds (hu i)

/-- An open set containing every modification before `k` contains
all sequences agreeing on a suitable interval starting at `k`. -/
theorem controls_interval {V : Set Bits} (ho : IsOpen V) {x : Bits} {k : ℕ}
    (h : prefixVariants x k ⊆ V) :
    ∃ m, ∀ y : Bits, (∀ i ≥ k, i < m → y i = x i) → y ∈ V := by
  have he : ∀ᶠ m : ℕ in atTop, ∀ z ∈ prefixVariants x k, ∀ y : Bits,
      (∀ i < m, y i = z i) → y ∈ V :=
    (eventually_all_finite (prefixVariants_finite x k)).mpr fun _ hz ↦ controls_prefix ho (h hz)
  obtain ⟨m, hm⟩ := he.exists
  refine ⟨m, fun y hy ↦ ?_⟩
  let z : Bits := fun i ↦ if i < k then y i else x i
  have hz : z ∈ prefixVariants x k := fun i hi ↦ ite_eq_right (not_lt.mpr hi)
  apply hm z hz y
  intro i hi
  by_cases hik : i < k
  · exact (ite_eq_left hik).symm
  exact (hy i (not_lt.mp hik) hi).trans (ite_eq_right hik).symm

/-- One side of a family of patterns, including all finite changes. -/
def side (S : Set Pattern) (b : Bool) : Set Bits := ⋃ p ∈ S, variants (p.point b)

/-- A request specifies a side, a family of tiles and a bound on intervals. -/
abbrev Request := Bool × Set Tile × (ℕ → ℕ)

/-- A stage refines everything before it, meets the gap request and
ensures that whenever finite subsets can be covered through this stage,
there is a selection also covering all possible future points. -/
structure Meets (q : Pattern) (S : Set Pattern) (t : Request) : Prop where
  /-- Modulo finite error, the new pattern extends all previous ones. -/
  refines : ∀ p ∈ S, q.Refines p
  /-- Infinitely many prescribed intervals for a later witness against γ. -/
  gaps : q.Gaps t.2.2
  /-- Termwise lower bounds for the increasing sequence of free coordinates. -/
  thin : q.Thin t.2.2
  /-- Either the family already fails, or it admits a persistent selection. -/
  select : Catches t.2.1 (side S t.1 ∪ variants (q.point t.1)) →
    Selects t.2.1 (side S t.1 ∪ {x | q.Admits x})

private theorem initial_selection {U : Set Tile} {D : Set Bits} (hc : D.Countable)
    {x : Bits} (h : Catches U (D ∪ variants x)) :
    ∃ (u : ℕ → Tile) (m : ℕ → ℕ), (∀ i, u i ∈ U) ∧
      (∀ y ∈ D, ∀ᶠ i in atTop, y ∈ (u i).region) ∧
      ∀ i, ∀ y : Bits, (∀ j ≥ i, j < m i → y j = x j) → y ∈ (u i).region := by
  obtain ⟨E, hf, hs, he⟩ := exhaustion hc
  have hp : ∀ i, prefixVariants x i ⊆ variants x :=
    fun i _ hy ↦ eventually_atTop.mpr ⟨i, hy⟩
  choose u hu hsub using fun i ↦ h (E i ∪ prefixVariants x i)
    ((hf i).union (prefixVariants_finite x i)) (union_subset_union (hs i) (hp i))
  choose m hm using fun i ↦ controls_interval (u i).isOpen
    (subset_union_right.trans (hsub i) : prefixVariants x i ⊆ (u i).region)
  exact ⟨u, m, hu, fun y hy ↦ (he y hy).mono fun i hi ↦ hsub i (.inl hi), hm⟩

/-- One step after any countable chain. -/
theorem exists_meets {S : Set Pattern} (hS : S.Countable) (hs : Pattern.Chain S)
    (t : Request) : ∃ q, Meets q S t := by
  rcases t with ⟨b, U, f⟩
  obtain ⟨p, hp⟩ := hs.diagonal hS
  have hc : (side S b).Countable := hS.biUnion fun _ _ ↦ variants_countable _
  by_cases h : Catches U (side S b ∪ variants (p.point b))
  · obtain ⟨u, m, hu, he, hm⟩ := initial_selection hc h
    obtain ⟨q, k, hq, _, hb, hk, ht, hn⟩ := p.sparse b (fun n ↦ max (m n) (f n))
    refine ⟨q, fun r hr ↦ hq.trans (hp r hr), ?_, ht.mono (fun _ ↦ le_max_right _ _),
      fun _ ↦ ⟨u ∘ k, fun n ↦ hu _, ?_⟩⟩
    · exact fun i ↦ ⟨k i, hk.id_le i, fun j hj hjf ↦
        hn i j hj (hjf.trans_le (le_max_right _ _))⟩
    rintro y (hy | hy)
    · exact hk.tendsto_atTop.eventually (he y hy)
    obtain ⟨N, hN⟩ := eventually_atTop.mp (show q.Admits y from hy)
    filter_upwards [eventually_ge_atTop N] with i hi
    apply hm
    intro j hj hjm
    have hfree := hn i j hj (hjm.trans_le (le_max_left _ _))
    exact (hN j ((hi.trans (hk.id_le i)).trans hj) hfree).trans (congrFun hb j)
  obtain ⟨q, k, hq, hb, _, hk, ht, hn⟩ := p.sparse b f
  refine ⟨q, fun r hr ↦ hq.trans (hp r hr), fun i ↦ ⟨k i, hk.id_le i, hn i⟩, ht, ?_⟩
  change Catches U (side S b ∪ variants (q.point b)) → _
  rw [hb]
  exact fun hw ↦ (h hw).elim

/-! ### Transfinite recursion -/

open Cardinal

private theorem request_bound : #Request ≤ 𝔠 := by
  have h₁ : #(Set Tile) ≤ 𝔠 := by
    rw [mk_set, continuum]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  have h₂ : #(ℕ → ℕ) = 𝔠 := by simp only [mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]
  unfold Request
  simp only [mk_prod, lift_id, h₂]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum)
    (mul_le_mul' h₁ le_rfl)).trans (by rw [continuum_mul_self, continuum_mul_self])

/-- Under CH all requests can be listed along the first uncountable ordinal. -/
theorem enumerate (hCH : continuum.{0} = aleph 1) :
    ∃ t : OmegaOne → Request, Surjective t := by
  have h : #Request ≤ #OmegaOne := by
    change #Request ≤ #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [mk_toType, Ordinal.card_omega, ← hCH]
    exact request_bound
  obtain ⟨e⟩ := h
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

private theorem step (t : Request) (a : OmegaOne) (prev : ∀ b, b < a → Pattern) :
    ∃ q, ∀ S, S = range (fun b : Iio a ↦ prev b.val b.property) → Pattern.Chain S →
      Meets q S t := by
  let S := range fun b : Iio a ↦ prev b.val b.property
  by_cases h : Pattern.Chain S
  · have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨q, hq⟩ := exists_meets (countable_range _) h t
    exact ⟨q, by rintro _ rfl _; exact hq⟩
  exact ⟨Pattern.blank, by rintro _ rfl hs; exact (h hs).elim⟩

private def build (t : OmegaOne → Request) : OmegaOne → Pattern :=
  wellFounded_lt.fix fun a prev ↦ (step (t a) a prev).choose

/-- The patterns at the stages strictly before `a`. -/
def earlier (p : OmegaOne → Pattern) (a : OmegaOne) : Set Pattern :=
  range fun b : Iio a ↦ p b.val

theorem mem_earlier (p : OmegaOne → Pattern) {a b : OmegaOne} (h : b < a) :
    p b ∈ earlier p a := ⟨⟨b, h⟩, rfl⟩

private theorem comparable {p : OmegaOne → Pattern} {t : OmegaOne → Request} {a b : OmegaOne}
    (ha : Meets (p a) (earlier p a) (t a)) (hb : Meets (p b) (earlier p b) (t b)) :
    (p a).Refines (p b) ∨ (p b).Refines (p a) := by
  rcases lt_trichotomy a b with h | rfl | h
  · exact .inr (hb.refines _ (mem_earlier p h))
  · exact .inl (p a).refines_self
  · exact .inl (ha.refines _ (mem_earlier p h))

private theorem build_spec (t : OmegaOne → Request) (a : OmegaOne) :
    Meets (build t a) (earlier (build t) a) (t a) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have h : Pattern.Chain (earlier (build t) a) := by
      rintro _ ⟨b, rfl⟩ _ ⟨c, rfl⟩
      exact comparable (ih b b.property) (ih c c.property)
    rw [build, WellFounded.fix_eq]
    exact (step (t a) a fun b _ ↦ build t b).choose_spec _ rfl h

/-- A chain along which all requests are met. -/
theorem exists_tower (hCH : continuum.{0} = aleph 1) :
    ∃ p : OmegaOne → Pattern, (∀ a b, a < b → (p b).Refines (p a)) ∧
      Pattern.Chain (range p) ∧
      ∀ t : Request, ∃ a, Meets (p a) (earlier p a) t := by
  obtain ⟨t, ht⟩ := enumerate hCH
  refine ⟨build t, fun _ b h ↦ (build_spec t b).refines _ (mem_earlier _ h), ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact comparable (build_spec t a) (build_spec t b)
  · intro s
    obtain ⟨a, rfl⟩ := ht s
    exact ⟨a, build_spec t a⟩

end TopologyByExample.GammaPair
