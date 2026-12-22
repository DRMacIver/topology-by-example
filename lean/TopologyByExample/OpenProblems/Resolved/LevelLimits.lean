/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A sequential, sequentially compact space with Hausdorff compact subsets that is not Baire

Let `X` be the disjoint union of the set `T` of finite sequences of natural numbers and
`ω₁ × 2 ^ ℕ`. Points of `T` have level zero and `(β, r)` has level `β`. An infinite countable set
has type `τ` if its points have levels below `τ` and, for each `γ < τ`, only finitely many of them
have levels below `γ`. Every infinite set contains a set with a type.

Extend the family of the sets `{t⌢n : n}`, for `t ∈ T`, to a maximal almost disjoint family of sets
with a type. Assign to `{t⌢n : n}` the limit `t`, and to the other members of type `τ` distinct
limits of level `τ`. A set is open if it contains almost all of each member whose limit it contains.

* Every infinite set meets a member in an infinite set, so the space is sequentially compact. It is
  sequential by definition.
* If a compact set meets a member in an infinite set, it contains the limit. Compact sets are
  thus closed.
* Suppose a compact set `K` meets infinitely many members in infinite sets. Then by diagonalization
  it meets uncountably many, and it has uncountably many points of some level `δ`. By induction
  it has uncountably many points of every level above `δ`: a sequence in `K` of type `τ` can be
  chosen outside any countable set. But the points of level at most `α` form an open set, so the
  levels of points of `K` are bounded.
* So a compact set meets only finitely many members in infinite sets, and it is Hausdorff.
* The countable set `T` is open and has no isolated points, so the space is not a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.LevelLimits

/-- The finite sequences, and countably many levels of further points for each countable ordinal. -/
def Point : Type := List ℕ ⊕ OmegaOne × (ℕ → Bool)

/-- The point given by a finite sequence. -/
def seq (s : List ℕ) : Point := Sum.inl s

/-- The level of a point. -/
def lev : Point → OmegaOne
  | .inl _ => ⊥
  | .inr p => p.1

/-- A set without elements is finite. -/
theorem finite_of_notMem {α : Type*} {S : Set α} (h : ∀ x, x ∉ S) : S.Finite :=
  finite_empty.subset fun x hx ↦ h x hx

theorem seq_injective : Function.Injective seq := Sum.inl_injective

/-- The one-term extensions of a finite sequence. -/
def children (t : List ℕ) : Set Point := range fun n ↦ seq (n :: t)

/-- A set of points below a level, almost all of them above any lower level. -/
def HasType (A : Set Point) (τ : OmegaOne) : Prop :=
  (∀ a ∈ A, lev a < τ) ∧ ∀ γ < τ, {a ∈ A | lev a < γ}.Finite

theorem HasType.mono {A B : Set Point} {τ : OmegaOne} (h : HasType B τ) (hA : A ⊆ B) :
    HasType A τ :=
  ⟨fun a ha ↦ h.1 a (hA ha), fun γ hγ ↦ (h.2 γ hγ).subset fun _ ha ↦ ⟨hA ha.1, ha.2⟩⟩

theorem HasType.unique {A B : Set Point} {τ τ' : OmegaOne} (h : HasType A τ) (h' : HasType B τ')
    (hi : (A ∩ B).Infinite) : τ = τ' := by
  rcases lt_trichotomy τ τ' with hlt | rfl | hlt
  · exact (hi ((h'.2 τ hlt).subset fun a ha ↦ ⟨ha.2, h.1 a ha.1⟩)).elim
  · rfl
  · exact (hi ((h.2 τ' hlt).subset fun a ha ↦ ⟨ha.1, h'.1 a ha.2⟩)).elim

/-- Every infinite set contains an infinite countable set with a type. -/
theorem exists_hasType {S : Set Point} (hS : S.Infinite) :
    ∃ A ⊆ S, A.Countable ∧ A.Infinite ∧ ∃ τ, HasType A τ := by
  let e := hS.natEmbedding
  let B : Set Point := range fun n ↦ (e n : Point)
  have hBi : B.Infinite := infinite_range_of_injective fun m n h ↦ e.injective (Subtype.ext h)
  have hBc : B.Countable := countable_range _
  have hBS : B ⊆ S := range_subset_iff.mpr fun n ↦ (e n).property
  obtain ⟨σ, hσ⟩ := OmegaOne.bddAbove_of_countable (hBc.image lev)
  have hex : ∃ τ, {a ∈ B | lev a < τ}.Infinite := by
    obtain ⟨τ, hτ⟩ := exists_gt σ
    exact ⟨τ, hBi.mono fun a ha ↦ ⟨ha, (hσ (mem_image_of_mem _ ha)).trans_lt hτ⟩⟩
  obtain ⟨τ, hτ, hmin⟩ := wellFounded_lt.has_min {τ | {a ∈ B | lev a < τ}.Infinite} hex
  refine ⟨{a ∈ B | lev a < τ}, fun a ha ↦ hBS ha.1, hBc.mono fun a ha ↦ ha.1, hτ, τ,
    fun a ha ↦ ha.2, fun γ hγ ↦ ?_⟩
  by_contra h
  refine hmin γ (Set.Infinite.mono (s := {a ∈ {a ∈ B | lev a < τ} | lev a < γ}) ?_ h) hγ
  exact fun a ha ↦ ⟨ha.1.1, ha.2⟩

theorem children_hasType (t : List ℕ) : ∃ τ, HasType (children t) τ := by
  obtain ⟨τ, hτ⟩ := exists_gt (⊥ : OmegaOne)
  obtain ⟨τ, hτ, hmin⟩ := wellFounded_lt.has_min {τ : OmegaOne | ⊥ < τ} ⟨τ, hτ⟩
  refine ⟨τ, ?_, fun γ hγ ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact hτ
  · refine finite_of_notMem ?_
    rintro _ ⟨⟨n, rfl⟩, h⟩
    exact hmin γ h hγ

theorem children_infinite (t : List ℕ) : (children t).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (List.cons.inj (seq_injective h)).1

theorem eq_of_mem_children {s t : List ℕ} {x : Point} (hs : x ∈ children s) (ht : x ∈ children t) :
    s = t := by
  obtain ⟨m, rfl⟩ := hs
  obtain ⟨n, h⟩ := ht
  exact (List.cons.inj (seq_injective h)).2.symm

/-- An almost disjoint family of infinite countable sets with types. -/
def IsAD (𝒜 : Set (Set Point)) : Prop :=
  (∀ A ∈ 𝒜, A.Countable ∧ A.Infinite ∧ ∃ τ, HasType A τ) ∧ 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite

theorem exists_family : ∃ 𝒜, range children ⊆ 𝒜 ∧ IsAD 𝒜 ∧
    ∀ S : Set Point, S.Infinite → ∃ A ∈ 𝒜, (A ∩ S).Infinite := by
  have h₀ : IsAD (range children) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨t, rfl⟩
      exact ⟨countable_range _, children_infinite t, children_hasType t⟩
    · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
      exact finite_of_notMem fun x hx ↦
        hst (congrArg children (eq_of_mem_children hx.1 hx.2))
  have hu (c : Set (Set (Set Point))) (hc : c ⊆ {𝒜 | IsAD 𝒜}) (hchain : IsChain (· ⊆ ·) c) :
      IsAD (⋃₀ c) := by
    refine ⟨?_, ?_⟩
    · rintro A ⟨ℬ, hℬ, hA⟩
      exact (hc hℬ).1 A hA
    · rintro A ⟨ℬ, hℬ, hA⟩ B ⟨𝒞, h𝒞, hB⟩ hne
      rcases hchain.total hℬ h𝒞 with h | h
      · exact (hc h𝒞).2 (h hA) hB hne
      · exact (hc hℬ).2 hA (h hB) hne
  obtain ⟨𝒜, h𝒜, hmax⟩ := zorn_subset_nonempty {𝒜 | IsAD 𝒜} (fun c hc hchain _ ↦
    ⟨⋃₀ c, hu c hc hchain, fun s hs ↦ subset_sUnion_of_mem hs⟩) _ h₀
  refine ⟨𝒜, h𝒜, hmax.prop, fun S hS ↦ ?_⟩
  obtain ⟨B, hBS, hBc, hBi, hB⟩ := exists_hasType hS
  by_contra! h
  have hfin (A : Set Point) (hA : A ∈ 𝒜) : (A ∩ B).Finite :=
    (h A hA).subset (inter_subset_inter_right _ hBS)
  have hB𝒜 : B ∈ 𝒜 := by
    refine hmax.le_of_ge (y := insert B 𝒜) ⟨?_, ?_⟩ (subset_insert _ _) (mem_insert _ _)
    · rintro A (rfl | hA)
      · exact ⟨hBc, hBi, hB⟩
      · exact hmax.prop.1 A hA
    · rintro A (rfl | hA) C (rfl | hC) hne
      · exact (hne rfl).elim
      · exact inter_comm _ C ▸ hfin C hC
      · exact hfin A hA
      · exact hmax.prop.2 hA hC hne
  exact hBi (inter_self B ▸ hfin B hB𝒜)

theorem mk_point : #Point ≤ 𝔠 := by
  have h₁ : #OmegaOne = ℵ₁ := by
    rw [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega]
  have h₂ : #(OmegaOne × (ℕ → Bool)) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, h₁]
    refine (mul_le_mul' aleph_one_le_continuum (le_of_eq ?_)).trans continuum_mul_self.le
    simp
  rw [Point, mk_sum, lift_id, lift_id]
  exact (add_le_add (mk_le_aleph0.trans aleph0_le_continuum) h₂).trans continuum_add_self.le

/-- The countable infinite sets have codes. -/
theorem exists_code : ∃ c : Set Point → ℕ → Bool,
    ∀ A B, A.Countable → A.Nonempty → B.Countable → B.Nonempty → c A = c B → A = B := by
  have h : #(ℕ → Point) ≤ #(ℕ → Bool) := by
    have h₁ : #(ℕ → Bool) = 𝔠 := by simp
    rw [h₁, ← power_def]
    exact (power_le_power_right mk_point).trans (by simp)
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.mp h
  have hex (A : Set Point) : ∃ f : ℕ → Point, A.Countable → A.Nonempty → A = range f := by
    by_cases hA : A.Countable ∧ A.Nonempty
    · obtain ⟨f, hf⟩ := hA.1.exists_eq_range hA.2
      exact ⟨f, fun _ _ ↦ hf⟩
    · exact ⟨fun _ ↦ seq [], fun h₁ h₂ ↦ (hA ⟨h₁, h₂⟩).elim⟩
  choose f hf using hex
  refine ⟨fun A ↦ e (f A), fun A B hA hA' hB hB' h ↦ ?_⟩
  rw [hf A hA hA', hf B hB hB', e.injective h]

/-- A maximal almost disjoint family with limits. -/
structure Limits where
  /-- The members of the family. -/
  family : Set (Set Point)
  /-- The limit of a member. -/
  lim : Set Point → Point
  /-- Members are countable, infinite and have a type. -/
  isAD : IsAD family
  /-- Every infinite set meets a member in an infinite set. -/
  meets : ∀ S : Set Point, S.Infinite → ∃ A ∈ family, (A ∩ S).Infinite
  /-- The sets of one-term extensions are members. -/
  children_mem : ∀ t, children t ∈ family
  /-- Their limits are the sequences that are extended. -/
  lim_children : ∀ t, lim (children t) = seq t
  /-- The other members have limits outside the finite sequences. -/
  lim_ne : ∀ A ∈ family, A ∉ range children → ∀ t, lim A ≠ seq t
  /-- The level of the limit of any other member is its type. -/
  lev_lim : ∀ A ∈ family, A ∉ range children → ∀ τ, HasType A τ → lev (lim A) = τ
  /-- Different members have different limits. -/
  injOn : InjOn lim family

theorem exists_limits : Nonempty Limits := by
  classical
  obtain ⟨𝒜, hc, had, hm⟩ := exists_family
  obtain ⟨c, hcode⟩ := exists_code
  have hτ (A : Set Point) : ∃ τ, A ∈ 𝒜 → HasType A τ := by
    by_cases hA : A ∈ 𝒜
    · obtain ⟨τ, h⟩ := (had.1 A hA).2.2
      exact ⟨τ, fun _ ↦ h⟩
    · exact ⟨⊥, fun h ↦ (hA h).elim⟩
  choose τ hτ using hτ
  let l (A : Set Point) : Point :=
    if h : A ∈ range children then seq h.choose else Sum.inr (τ A, c A)
  have hl (t : List ℕ) : l (children t) = seq t := by
    have h : children t ∈ range children := mem_range_self t
    have h' := h.choose_spec
    obtain ⟨x, hx⟩ := (children_infinite t).nonempty
    refine (dite_eq_left h).trans ?_
    exact congrArg seq (eq_of_mem_children (h'.symm.subset hx) hx)
  have hl' (A : Set Point) (h : A ∉ range children) : l A = Sum.inr (τ A, c A) := dite_eq_right h
  refine ⟨⟨𝒜, l, had, hm, fun t ↦ hc (mem_range_self t), hl, fun A _ h t ht ↦ ?_,
    fun A hA h σ hσ ↦ ?_, fun A hA B hB h ↦ ?_⟩⟩
  · rw [hl' A h] at ht
    exact Sum.inr_ne_inl ht
  · rw [hl' A h]
    exact (hτ A hA).unique hσ (by simpa using (had.1 A hA).2.1)
  · by_cases hA' : A ∈ range children <;> by_cases hB' : B ∈ range children
    · obtain ⟨s, rfl⟩ := hA'
      obtain ⟨t, rfl⟩ := hB'
      rw [hl, hl] at h
      exact congrArg children (seq_injective h)
    · obtain ⟨s, rfl⟩ := hA'
      rw [hl, hl' B hB'] at h
      exact (Sum.inl_ne_inr h).elim
    · obtain ⟨t, rfl⟩ := hB'
      rw [hl, hl' A hA'] at h
      exact (Sum.inr_ne_inl h).elim
    · rw [hl' A hA', hl' B hB'] at h
      exact hcode A B (had.1 A hA).1 (had.1 A hA).2.1.nonempty (had.1 B hB).1
        (had.1 B hB).2.1.nonempty (Prod.mk.inj (Sum.inr_injective h)).2

/-! ### The space -/

/-- The points, with a topology depending on the family. -/
def Space (_L : Limits) : Type := Point

variable {L : Limits}

instance : TopologicalSpace (Space L) where
  IsOpen U := ∀ A ∈ L.family, L.lim A ∈ U → (A \ U).Finite
  isOpen_univ := fun A _ _ ↦ by
    exact finite_of_notMem fun x hx ↦ hx.2 (mem_univ x)
  isOpen_inter := fun U V hU hV A hA h ↦ by
    refine ((hU A hA h.1).union (hV A hA h.2)).subset fun x hx ↦ ?_
    by_cases hx' : x ∈ U
    · exact Or.inr ⟨hx.1, fun h ↦ hx.2 ⟨hx', h⟩⟩
    · exact Or.inl ⟨hx.1, hx'⟩
  isOpen_sUnion := by
    rintro S hS A hA ⟨U, hU, h⟩
    exact (hS U hU A hA h).subset fun x hx ↦ ⟨hx.1, fun hx' ↦ hx.2 ⟨U, hU, hx'⟩⟩

theorem isOpen_iff {U : Set (Space L)} :
    IsOpen U ↔ ∀ A ∈ L.family, L.lim A ∈ U → (A \ U).Finite := Iff.rfl

theorem isClosed_iff {C : Set (Space L)} :
    IsClosed C ↔ ∀ A ∈ L.family, (A ∩ C).Infinite → L.lim A ∈ C := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine forall₂_congr fun A _ ↦ ?_
  have h : A \ Cᶜ = A ∩ C := by
    ext x
    exact and_congr_right fun _ ↦ not_not
  constructor
  · intro h' hi
    by_contra hC
    exact hi (h ▸ h' hC)
  · intro h' hC
    by_contra hi
    exact hC (h' (h ▸ hi))

instance : T1Space (Space L) := ⟨fun x ↦ isClosed_iff.mpr fun _ _ h ↦
  (h ((finite_singleton x).subset inter_subset_right)).elim⟩

/-- A subset of a member is closed after adding the limit. -/
theorem isClosed_insert {A D : Set Point} (hA : A ∈ L.family) (hD : D ⊆ A) :
    IsClosed (insert (L.lim A) D : Set (Space L)) := by
  refine isClosed_iff.mpr fun B hB hi ↦ ?_
  by_cases h : B = A
  · exact h ▸ mem_insert _ _
  · refine (hi (((L.isAD.2 hB hA h).insert (L.lim A)).subset ?_)).elim
    rintro x ⟨hxB, rfl | hx⟩
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hxB, hD hx⟩

/-- A sequence in a member that leaves all finite sets converges to the limit. -/
theorem tendsto_lim {A : Set Point} (hA : A ∈ L.family) {u : ℕ → Space L} (hu : ∀ n, u n ∈ A)
    (hc : Tendsto u atTop cofinite) : Tendsto u atTop (𝓝 (L.lim A : Space L)) := by
  refine tendsto_nhds.mpr fun U hU h ↦ ?_
  filter_upwards [hc.eventually (isOpen_iff.mp hU A hA h).compl_mem_cofinite] with n hn
  by_contra hnU
  exact hn ⟨hu n, hnU⟩

instance : SeqCompactSpace (Space L) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases h : ∃ x, ∃ᶠ n in atTop, u n = x
  · obtain ⟨x, hx⟩ := h
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hx
    exact ⟨x, mem_univ _, φ, hφ, tendsto_const_nhds.congr fun n ↦ (h n).symm⟩
  · push Not at h
    have hc : Tendsto u atTop cofinite := fun S hS ↦
      ((eventually_all_finite (mem_cofinite.mp hS)).mpr fun x _ ↦ h x).mono
        fun n hn ↦ by_contra fun hnS ↦ hn _ hnS rfl
    have hr : (range u).Infinite := fun hf ↦ by
      obtain ⟨n, hn⟩ := (hc.eventually hf.compl_mem_cofinite).exists
      exact hn (mem_range_self n)
    obtain ⟨A, hA, hi⟩ := L.meets _ hr
    have hfr : ∃ᶠ n in atTop, u n ∈ A := by
      refine Nat.frequently_atTop_iff_infinite.mpr fun hf ↦ hi ((hf.image u).subset ?_)
      rintro _ ⟨hx, n, rfl⟩
      exact ⟨n, hx, rfl⟩
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop hfr
    exact ⟨L.lim A, mem_univ _, φ, hφ, tendsto_lim hA h (hc.comp hφ.tendsto_atTop)⟩

instance : SequentialSpace (Space L) := by
  refine ⟨fun C hC ↦ isClosed_iff.mpr fun A hA hi ↦ ?_⟩
  let e := hi.natEmbedding
  have he : Function.Injective fun n ↦ (e n : Point) :=
    fun m n h ↦ e.injective (Subtype.ext h)
  refine hC (x := fun n ↦ (e n : Point)) (fun n ↦ (e n).property.2)
    (tendsto_lim hA (fun n ↦ (e n).property.1) ?_)
  rw [← Nat.cofinite_eq_atTop]
  exact he.tendsto_cofinite

theorem not_baireSpace : ¬ BaireSpace (Space L) := by
  intro _
  have hd := dense_iInter_of_isOpen (f := fun s : List ℕ ↦ ({seq s}ᶜ : Set (Space L)))
    (fun s ↦ isOpen_compl_singleton) fun s ↦ ?_
  · have ho : IsOpen (range seq : Set (Space L)) := by
      refine isOpen_iff.mpr fun A hA h ↦ ?_
      by_cases hA' : A ∈ range children
      · obtain ⟨t, rfl⟩ := hA'
        refine finite_of_notMem ?_
        rintro _ ⟨⟨n, rfl⟩, hx⟩
        exact hx (mem_range_self _)
      · obtain ⟨t, ht⟩ := h
        exact (L.lim_ne A hA hA' t ht.symm).elim
    obtain ⟨_, ⟨s, rfl⟩, hs⟩ := hd.inter_open_nonempty _ ho ⟨seq [], mem_range_self _⟩
    exact mem_iInter.mp hs s rfl
  · refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
    by_cases h : x = seq s
    · have hf := isOpen_iff.mp hU _ (L.children_mem s) ((L.lim_children s).symm ▸ h ▸ hx)
      obtain ⟨y, hy, hyf⟩ := (children_infinite s).exists_notMem_finite hf
      refine ⟨y, by_contra fun h ↦ hyf ⟨hy, h⟩, fun hys ↦ ?_⟩
      obtain ⟨n, rfl⟩ := hy
      exact List.cons_ne_self n s (seq_injective hys)
    · exact ⟨x, hx, h⟩

/-! ### Compact sets -/

/-- A compact set contains the limits of the members it meets in infinite sets. -/
theorem lim_mem {K : Set (Space L)} (hK : IsCompact K) {A : Set Point} (hA : A ∈ L.family)
    (hi : (A ∩ K).Infinite) : L.lim A ∈ K := by
  by_contra hn
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover
    (fun a : Point ↦ (insert (L.lim A) ((A ∩ K) \ {a}) : Set (Space L))ᶜ)
    (fun a ↦ (isClosed_insert hA (D := (A ∩ K) \ {a}) fun x hx ↦ hx.1.1).isOpen_compl) fun x hx ↦ by
      refine mem_iUnion.mpr ⟨x, ?_⟩
      rintro (h | h)
      · exact hn (h ▸ hx)
      · exact h.2 rfl
  refine hi (F.finite_toSet.subset fun x hx ↦ ?_)
  obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hF hx.2)
  have hax : x = a := by
    by_contra hne
    exact hxa (Or.inr ⟨hx, hne⟩)
  exact hax ▸ ha

/-- The points up to a given level form an open set. -/
theorem isOpen_lev_le (α : OmegaOne) : IsOpen {x : Space L | lev x ≤ α} := by
  refine isOpen_iff.mpr fun A hA h ↦ ?_
  refine finite_empty.subset fun a ⟨ha, han⟩ ↦ han ?_
  by_cases hA' : A ∈ range children
  · obtain ⟨t, rfl⟩ := hA'
    obtain ⟨n, rfl⟩ := ha
    exact (bot_le : ⊥ ≤ α)
  · obtain ⟨τ, hτ⟩ := (L.isAD.1 A hA).2.2
    exact ((hτ.1 a ha).le.trans (L.lev_lim A hA hA' τ hτ).ge).trans h

theorem exists_lev_le {K : Set (Space L)} (hK : IsCompact K) : ∃ α, ∀ x ∈ K, lev x ≤ α := by
  obtain ⟨α, hα⟩ := hK.elim_directed_cover (fun α ↦ {x : Space L | lev x ≤ α}) isOpen_lev_le
    (fun x _ ↦ mem_iUnion.mpr ⟨lev x, le_refl (lev x)⟩)
    (directed_of_isDirected_le fun _ _ h _ hx ↦ le_trans hx h)
  exact ⟨α, hα⟩

/-- Uncountably many points at the levels between two give uncountably many at the upper one. -/
theorem uncountable_step {K : Set (Space L)} (hK : IsCompact K) {δ τ : OmegaOne} (hδ : δ < τ)
    (h : ∀ γ, δ ≤ γ → γ < τ → ¬ {x ∈ K | lev x = γ}.Countable) :
    ¬ {x ∈ K | lev x = τ}.Countable := by
  classical
  intro hc
  let ℬ := {B ∈ L.family | B ∉ range children ∧ HasType B τ ∧ (B ∩ K).Infinite}
  have hℬ : ℬ.Countable := by
    refine MapsTo.countable_of_injOn (f := L.lim) (t := {x ∈ K | lev x = τ}) ?_
      (L.injOn.mono fun B hB ↦ hB.1) hc
    exact fun B hB ↦ ⟨lim_mem hK hB.1 hB.2.2.2, L.lev_lim B hB.1 hB.2.1 τ hB.2.2.1⟩
  let E : Set Point := (⋃₀ ℬ) ∪ range seq
  have hE : E.Countable :=
    (hℬ.sUnion fun B hB ↦ (L.isAD.1 B hB.1).1).union (countable_range _)
  obtain ⟨b, hb⟩ := (OmegaOne.countable_Iio τ).exists_eq_range ⟨δ, hδ⟩
  let d (n : ℕ) : OmegaOne := (Finset.range (n + 1)).sup' ⟨0, by simp⟩ fun k ↦ max δ (b k)
  have hbτ (k : ℕ) : b k < τ := hb.ge (mem_range_self k)
  have hdτ (n : ℕ) : d n < τ := (Finset.sup'_lt_iff _).mpr fun k _ ↦ max_lt hδ (hbτ k)
  have hdb {k n : ℕ} (hk : k ≤ n) : max δ (b k) ≤ d n :=
    Finset.le_sup' (fun k ↦ max δ (b k)) (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))
  have hinf (n : ℕ) : ({x ∈ K | lev x = d n} \ E).Infinite := fun hf ↦
    h (d n) ((le_max_left _ _).trans (hdb (Nat.zero_le n))) (hdτ n)
      ((hf.countable.union hE).mono fun x hx ↦ by
        by_cases hxE : x ∈ E
        · exact Or.inr hxE
        · exact Or.inl ⟨hx, hxE⟩)
  obtain ⟨f, hf, hfr⟩ := exists_seq_of_forall_finset_exists
    (fun p : ℕ × Point ↦ p.2 ∈ {x ∈ K | lev x = d p.1} \ E)
    (fun p q ↦ p.1 < q.1 ∧ p.2 ≠ q.2) fun F _ ↦ by
      let n := F.sup Prod.fst + 1
      obtain ⟨x, hx, hxF⟩ := (hinf n).exists_notMem_finset (F.image Prod.snd)
      refine ⟨(n, x), hx, fun p hp ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp),
        fun he ↦ hxF (Finset.mem_image.mpr ⟨p, hp, he⟩)⟩⟩
  have hmono : StrictMono fun n ↦ (f n).1 := fun m n hmn ↦ (hfr m n hmn).1
  have hinj : Function.Injective fun n ↦ (f n).2 := fun m n he ↦ by
    rcases lt_trichotomy m n with hmn | hmn | hmn
    · exact ((hfr m n hmn).2 he).elim
    · exact hmn
    · exact ((hfr n m hmn).2 he.symm).elim
  let S : Set Point := range fun n ↦ (f n).2
  have hS : HasType S τ := by
    refine ⟨?_, fun γ hγ ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact (hf n).1.2.trans_lt (hdτ _)
    · obtain ⟨k, rfl⟩ := hb.le hγ
      refine ((finite_Iio k).image fun n ↦ (f n).2).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      refine ⟨n, mem_Iio.mpr (not_le.mp fun hk ↦ ?_), rfl⟩
      refine hn.not_ge ?_
      rw [(hf n).1.2]
      exact (le_max_right _ _).trans (hdb (hk.trans hmono.le_apply))
  obtain ⟨B, hB, hBi⟩ := L.meets S (infinite_range_of_injective hinj)
  obtain ⟨σ, hσ⟩ := (L.isAD.1 B hB).2.2
  have hσ' : σ = τ := hσ.unique hS hBi
  obtain ⟨_, hxB, n, rfl⟩ := hBi.nonempty
  refine (hf n).2 (Or.inl ⟨B, ⟨hB, ?_, hσ' ▸ hσ, hBi.mono ?_⟩, hxB⟩)
  · rintro ⟨t, rfl⟩
    obtain ⟨m, hm⟩ := hxB
    exact (hf n).2 (Or.inr ⟨_, hm⟩)
  · rintro _ ⟨h₁, k, rfl⟩
    exact ⟨h₁, (hf k).1.1⟩

/-- A compact set has countably many points of each level. -/
theorem countable_lev {K : Set (Space L)} (hK : IsCompact K) (δ : OmegaOne) :
    {x ∈ K | lev x = δ}.Countable := by
  by_contra h
  have key (τ : OmegaOne) : δ ≤ τ → ¬ {x ∈ K | lev x = τ}.Countable := by
    induction τ using WellFoundedLT.induction with
    | ind τ ih =>
      intro hτ
      rcases hτ.eq_or_lt with rfl | hτ
      · exact h
      · exact uncountable_step hK hτ fun γ h₁ h₂ ↦ ih γ h₂ h₁
  obtain ⟨α, hα⟩ := exists_lev_le hK
  obtain ⟨τ, hτ⟩ := exists_gt (max α δ)
  refine key τ ((le_max_right _ _).trans hτ.le) ?_
  exact (finite_of_notMem (S := {x ∈ K | lev x = τ}) fun x hx ↦
    (hα x hx.1).not_gt (((le_max_left _ _).trans_lt hτ).trans_eq hx.2.symm)).countable

theorem countable_of_isCompact {K : Set (Space L)} (hK : IsCompact K) : K.Countable := by
  obtain ⟨α, hα⟩ := exists_lev_le hK
  refine ((OmegaOne.countable_Iic α).biUnion fun δ _ ↦ countable_lev hK δ).mono fun x hx ↦ ?_
  exact mem_iUnion₂.mpr ⟨lev x, hα x hx, hx, rfl⟩

/-- A compact set meets only finitely many members in infinite sets. -/
theorem finite_members {K : Set (Space L)} (hK : IsCompact K) :
    {A ∈ L.family | (A ∩ K).Infinite}.Finite := by
  by_contra hinf
  let 𝒩 := {A ∈ L.family | (A ∩ K).Infinite}
  have hc : 𝒩.Countable := MapsTo.countable_of_injOn (f := L.lim) (t := K)
    (fun A hA ↦ lim_mem hK hA.1 hA.2) (L.injOn.mono fun A hA ↦ hA.1) (countable_of_isCompact hK)
  let e := Set.Infinite.natEmbedding 𝒩 hinf
  obtain ⟨b, hb⟩ := hc.exists_eq_range ⟨_, (e 0).property⟩
  have hbm (j : ℕ) : b j ∈ 𝒩 := hb.ge (mem_range_self j)
  have hex (n : ℕ) : ∃ x ∈ (e n).val ∩ K, ∀ j ≤ n, b j ≠ (e n).val → x ∉ b j := by
    have hf : (⋃ j ∈ Iic n, {x | b j ≠ (e n).val ∧ x ∈ (e n).val ∩ b j}).Finite := by
      refine (finite_Iic n).biUnion fun j _ ↦ ?_
      by_cases h : b j = (e n).val
      · simp [h]
      · exact (L.isAD.2 (e n).property.1 (hbm j).1 (Ne.symm h)).subset fun x hx ↦ hx.2
    obtain ⟨x, hx, hxf⟩ := (e n).property.2.exists_notMem_finite hf
    exact ⟨x, hx, fun j hj hne hxj ↦ hxf (mem_iUnion₂.mpr ⟨j, hj, hne, hx.1, hxj⟩)⟩
  choose s hs hsb using hex
  have hfin (j : ℕ) : {n | s n ∈ b j}.Finite := by
    have h₁ : {n | (e n).val = b j}.Finite := Set.Subsingleton.finite fun m hm n hn ↦
      e.injective (Subtype.ext (hm.trans hn.symm))
    refine ((finite_Iio j).union h₁).subset fun n hn ↦ ?_
    by_contra h
    simp only [mem_union, mem_Iio, not_or, not_lt] at h
    exact hsb n j h.1 (fun he ↦ h.2 he.symm) hn
  have hS : (range s).Infinite := by
    intro hf
    have hu : (univ : Set ℕ).Finite := by
      refine (hf.biUnion (t := fun x ↦ {n | s n = x}) fun x hx ↦ ?_).subset fun n _ ↦
        mem_iUnion₂.mpr ⟨s n, mem_range_self n, rfl⟩
      obtain ⟨m, rfl⟩ := hx
      obtain ⟨j, hj⟩ := hb.le (e m).property
      exact (hfin j).subset fun n hn ↦ by
        change s n ∈ b j
        rw [show s n = s m from hn, hj]
        exact (hs m).1
    exact infinite_univ hu
  obtain ⟨B, hB, hBi⟩ := L.meets _ hS
  have hB𝒩 : B ∈ 𝒩 := ⟨hB, hBi.mono (by
    rintro _ ⟨h, n, rfl⟩
    exact ⟨h, (hs n).2⟩)⟩
  obtain ⟨j, rfl⟩ := hb.le hB𝒩
  refine hBi (((hfin j).image s).subset ?_)
  rintro _ ⟨h, n, rfl⟩
  exact ⟨n, h, rfl⟩

/-- Compact sets are closed and Hausdorff. -/
instance kcSquare : KCSquare (Space L) := by
  refine kcSquare_iff.mpr fun K hK ↦ ⟨isClosed_iff.mpr fun A hA ↦ lim_mem hK hA, ?_⟩
  let 𝒩 := {A ∈ L.family | (A ∩ K).Infinite}
  have h𝒩 : 𝒩.Finite := finite_members hK
  -- The part of the members with limit `x` away from the other members and all limits.
  let V (x : Point) : Set Point := insert x {y | y ∉ L.lim '' 𝒩 ∧ (∃ A ∈ 𝒩, L.lim A = x ∧ y ∈ A) ∧
    ∀ B ∈ 𝒩, L.lim B ≠ x → y ∉ B}
  have hV (x z : Point) (hxz : z ≠ x) :
      IsOpen ((V x \ {z}) ∪ Kᶜ : Set (Space L)) := by
    refine isOpen_iff.mpr fun A hA h ↦ ?_
    by_cases hi : (A ∩ K).Infinite
    · have hlK := lim_mem hK hA hi
      have hx : L.lim A = x := by
        rcases h with ⟨h | h, _⟩ | h
        · exact h
        · exact (h.1 ⟨A, ⟨hA, hi⟩, rfl⟩).elim
        · exact (h hlK).elim
      have hf : (⋃ B ∈ 𝒩, {y | L.lim B ≠ x ∧ y ∈ A ∩ B}).Finite := by
        refine h𝒩.biUnion fun B hB ↦ ?_
        by_cases hBx : L.lim B = x
        · simp [hBx]
        · exact (L.isAD.2 hA hB.1 fun he ↦ hBx (he ▸ hx)).subset fun y hy ↦ hy.2
      refine (((h𝒩.image L.lim).union hf).union (finite_singleton z)).subset fun y hy ↦ ?_
      by_contra hn
      simp only [mem_union, not_or] at hn
      refine hy.2 (Or.inl ⟨Or.inr ⟨hn.1.1, ⟨A, ⟨hA, hi⟩, hx, hy.1⟩, fun B hB hBx hyB ↦ ?_⟩, hn.2⟩)
      exact hn.1.2 (mem_iUnion₂.mpr ⟨B, hB, hBx, hy.1, hyB⟩)
    · refine (not_infinite.mp hi).subset fun y hy ↦ ⟨hy.1, ?_⟩
      by_contra hyK
      exact hy.2 (Or.inr hyK)
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : (x.val : Point) ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  refine ⟨Subtype.val ⁻¹' ((V x.val \ {y.val}) ∪ Kᶜ), Subtype.val ⁻¹' ((V y.val \ {x.val}) ∪ Kᶜ),
    (hV _ _ hne.symm).preimage continuous_subtypeVal, (hV _ _ hne).preimage continuous_subtypeVal,
    Or.inl ⟨mem_insert _ _, hne⟩, Or.inl ⟨mem_insert _ _, hne.symm⟩, disjoint_left.mpr ?_⟩
  rintro z (⟨h₁ | h₁, h₁'⟩ | h₁) (⟨h₂ | h₂, h₂'⟩ | h₂)
  · exact hne (h₁.symm.trans h₂)
  · exact h₂' h₁
  · exact h₂ z.property
  · exact h₁' h₂
  · obtain ⟨A, hA, hAx, hzA⟩ := h₁.2.1
    exact h₂.2.2 A hA (fun h ↦ hne (hAx.symm.trans h)) hzA
  · exact h₂ z.property
  all_goals exact h₁ z.property

/-- A sequential, sequentially compact space in which compact subsets are closed and Hausdorff need
not be a Baire space. -/
theorem exists_sequential_seqCompact_kcSquare_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), KCSquare X ∧ T1Space X ∧ SeqCompactSpace X ∧
      CountablyCompactSpace X ∧ SequentialSpace X ∧ CountablyTightSpace X ∧ ¬ BaireSpace X := by
  obtain ⟨L⟩ := exists_limits
  exact ⟨Space L, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, CompactHausdorff.sequential_countablyTight, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.LevelLimits
