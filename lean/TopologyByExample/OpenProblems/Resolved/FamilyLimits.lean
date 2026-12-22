/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A sequential, sequentially compact Hausdorff space that is not Baire

Let `X` be the disjoint union of the set `T` of finite sequences of natural numbers and
`2 ^ ℕ`. Extend the family of the sets `{t⌢n : n}`, for `t ∈ T`, to a maximal almost disjoint
family of infinite countable subsets of `X`. Assign to `{t⌢n : n}` the limit `t`, and to the other
members distinct limits outside `T`. A set is open if it contains almost all of each member whose
limit it contains.

* Every infinite set meets a member in an infinite set, so the space is sequentially compact. It is
  sequential by definition.
* Every point is the limit of at most one member. So two given points lie in a countable set `D`
  that contains each member whose limit it contains, and `D` is open. Enumerate `D`, colour the two
  points differently, and colour any other point like the first earlier point, if there is one, to
  whose member it belongs. Almost all points of a member have the colour of its limit `x`, because
  only the finitely many points before `x` can interfere, and their members are almost disjoint
  from that of `x`. The two colour classes are open.
* The countable set `T` is open and has no isolated points, so the space is not a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.FamilyLimits

/-- The finite sequences and continuum many further points. -/
def Point : Type := List ℕ ⊕ (ℕ → Bool)

/-- The point given by a finite sequence. -/
def seq (s : List ℕ) : Point := Sum.inl s

/-- A set without elements is finite. -/
theorem finite_of_notMem {α : Type*} {S : Set α} (h : ∀ x, x ∉ S) : S.Finite :=
  finite_empty.subset fun x hx ↦ h x hx

theorem seq_injective : Function.Injective seq := Sum.inl_injective

/-- The one-term extensions of a finite sequence. -/
def children (t : List ℕ) : Set Point := range fun n ↦ seq (n :: t)

theorem children_infinite (t : List ℕ) : (children t).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (List.cons.inj (seq_injective h)).1

theorem eq_of_mem_children {s t : List ℕ} {x : Point} (hs : x ∈ children s) (ht : x ∈ children t) :
    s = t := by
  obtain ⟨m, rfl⟩ := hs
  obtain ⟨n, h⟩ := ht
  exact (List.cons.inj (seq_injective h)).2.symm

/-- An almost disjoint family of infinite countable sets. -/
def IsAD (𝒜 : Set (Set Point)) : Prop :=
  (∀ A ∈ 𝒜, A.Countable ∧ A.Infinite) ∧ 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite

theorem exists_family : ∃ 𝒜, range children ⊆ 𝒜 ∧ IsAD 𝒜 ∧
    ∀ S : Set Point, S.Infinite → ∃ A ∈ 𝒜, (A ∩ S).Infinite := by
  have h₀ : IsAD (range children) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨t, rfl⟩
      exact ⟨countable_range _, children_infinite t⟩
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
  let e := hS.natEmbedding
  let B : Set Point := range fun n ↦ (e n : Point)
  have hBi : B.Infinite := infinite_range_of_injective fun m n h ↦ e.injective (Subtype.ext h)
  have hBc : B.Countable := countable_range _
  have hBS : B ⊆ S := range_subset_iff.mpr fun n ↦ (e n).property
  by_contra! h
  have hfin (A : Set Point) (hA : A ∈ 𝒜) : (A ∩ B).Finite :=
    (h A hA).subset (inter_subset_inter_right _ hBS)
  have hB𝒜 : B ∈ 𝒜 := by
    refine hmax.le_of_ge (y := insert B 𝒜) ⟨?_, ?_⟩ (subset_insert _ _) (mem_insert _ _)
    · rintro A (rfl | hA)
      · exact ⟨hBc, hBi⟩
      · exact hmax.prop.1 A hA
    · rintro A (rfl | hA) C (rfl | hC) hne
      · exact (hne rfl).elim
      · exact inter_comm _ C ▸ hfin C hC
      · exact hfin A hA
      · exact hmax.prop.2 hA hC hne
  exact hBi (inter_self B ▸ hfin B hB𝒜)

theorem mk_point : #Point ≤ 𝔠 := by
  rw [Point, mk_sum, lift_id, lift_id]
  exact (add_le_add (mk_le_aleph0.trans aleph0_le_continuum) (by simp)).trans
    continuum_add_self.le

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
  /-- Members are countable and infinite. -/
  isAD : IsAD family
  /-- Every infinite set meets a member in an infinite set. -/
  meets : ∀ S : Set Point, S.Infinite → ∃ A ∈ family, (A ∩ S).Infinite
  /-- The sets of one-term extensions are members. -/
  children_mem : ∀ t, children t ∈ family
  /-- Their limits are the sequences that are extended. -/
  lim_children : ∀ t, lim (children t) = seq t
  /-- The other members have limits outside the finite sequences. -/
  lim_ne : ∀ A ∈ family, A ∉ range children → ∀ t, lim A ≠ seq t
  /-- Different members have different limits. -/
  injOn : InjOn lim family

theorem exists_limits : Nonempty Limits := by
  classical
  obtain ⟨𝒜, hc, had, hm⟩ := exists_family
  obtain ⟨c, hcode⟩ := exists_code
  let l (A : Set Point) : Point :=
    if h : A ∈ range children then seq h.choose else Sum.inr (c A)
  have hl (t : List ℕ) : l (children t) = seq t := by
    have h : children t ∈ range children := mem_range_self t
    have h' := h.choose_spec
    obtain ⟨x, hx⟩ := (children_infinite t).nonempty
    refine (dite_eq_left h).trans ?_
    exact congrArg seq (eq_of_mem_children (h'.symm.subset hx) hx)
  have hl' (A : Set Point) (h : A ∉ range children) : l A = Sum.inr (c A) := dite_eq_right h
  refine ⟨⟨𝒜, l, had, hm, fun t ↦ hc (mem_range_self t), hl, fun A _ h t ht ↦ ?_,
    fun A hA B hB h ↦ ?_⟩⟩
  · rw [hl' A h] at ht
    exact Sum.inr_ne_inl ht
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
      exact hcode A B (had.1 A hA).1 (had.1 A hA).2.nonempty (had.1 B hB).1
        (had.1 B hB).2.nonempty (Sum.inr_injective h)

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

/-! ### Separation -/

/-- Any two points lie in a countable set containing every member whose limit it contains. -/
theorem exists_countable_closed (L : Limits) (x y : Point) : ∃ D : Set Point, D.Countable ∧
    x ∈ D ∧ y ∈ D ∧ ∀ A ∈ L.family, L.lim A ∈ D → A ⊆ D := by
  let next (S : Set Point) : Set Point := S ∪ ⋃₀ {A ∈ L.family | L.lim A ∈ S}
  have hnext {S : Set Point} (hS : S.Countable) : (next S).Countable := by
    refine hS.union (Set.Countable.sUnion ?_ fun A hA ↦ (L.isAD.1 A hA.1).1)
    exact MapsTo.countable_of_injOn (f := L.lim) (fun A hA ↦ hA.2)
      (L.injOn.mono fun A hA ↦ hA.1) hS
  let D (n : ℕ) : Set Point := next^[n] {x, y}
  have hD (n : ℕ) : D (n + 1) = next (D n) := Function.iterate_succ_apply' next n _
  have hc (n : ℕ) : (D n).Countable := by
    induction n with
    | zero => exact (toFinite {x, y}).countable
    | succ n ih => exact hD n ▸ hnext ih
  refine ⟨⋃ n, D n, countable_iUnion hc, mem_iUnion.mpr ⟨0, Or.inl rfl⟩,
    mem_iUnion.mpr ⟨0, Or.inr rfl⟩, fun A hA h a ha ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨n + 1, hD n ▸ Or.inr ⟨A, ⟨hA, hn⟩, ha⟩⟩

/-- Colour natural numbers so that `p` and `q` get different colours and any other number gets
the colour of the least smaller number related to it, if there is one. -/
theorem exists_colouring (r : ℕ → ℕ → Prop) {p q : ℕ} (hpq : p ≠ q) :
    ∃ c : ℕ → Bool, c p = true ∧ c q = false ∧ ∀ n, n ≠ p → n ≠ q → ∀ m < n, r m n →
      (∀ k < m, ¬ r k n) → c n = c m := by
  classical
  let F (n : ℕ) (c : ∀ m, m < n → Bool) : Bool :=
    if n = p then true else if n = q then false else
      if h : ∃ m, m < n ∧ r m n then c (Nat.find h) (Nat.find_spec h).1 else true
  let c : ℕ → Bool := wellFounded_lt.fix F
  have hc (n : ℕ) : c n = F n fun m _ ↦ c m := wellFounded_lt.fix_eq F n
  refine ⟨c, by rw [hc]; simp [F], by rw [hc]; simp [F, hpq.symm], fun n hp hq m hm hr hk ↦ ?_⟩
  have h : ∃ m, m < n ∧ r m n := ⟨m, hm, hr⟩
  have hf : Nat.find h = m := (Nat.find_eq_iff h).mpr ⟨⟨hm, hr⟩, fun k hk' h' ↦ hk k hk' h'.2⟩
  rw [hc]
  refine (ite_eq_right hp).trans ((ite_eq_right hq).trans ((dite_eq_left h).trans ?_))
  exact congrArg c hf

/-- The space is Hausdorff: in a countable open set, colour each point like the first point to
whose sequence it belongs. -/
instance t2Space : T2Space (Space L) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨D, hD, hx, hy, hcl⟩ := exists_countable_closed L x y
  obtain ⟨i, hi⟩ := Set.countable_iff_exists_injOn.mp hD
  let r (m n : ℕ) : Prop := ∃ B ∈ L.family, L.lim B ∈ D ∧ i (L.lim B) = m ∧ ∃ z ∈ B, i z = n
  obtain ⟨c, hcx, hcy, hc⟩ := exists_colouring r (fun h ↦ hxy (hi hx hy h))
  have key (A : Set Point) (hA : A ∈ L.family) (h : L.lim A ∈ D) :
      {z ∈ A | c (i z) ≠ c (i (L.lim A))}.Finite := by
    let ℬ := {B ∈ L.family | L.lim B ∈ D ∧ i (L.lim B) < i (L.lim A)}
    have hℬ : ℬ.Finite := by
      refine Set.Finite.of_injOn (f := fun B ↦ i (L.lim B)) (t := Iio (i (L.lim A)))
        (fun B hB ↦ hB.2.2) (fun B hB C hC h ↦ ?_) (finite_Iio _)
      exact L.injOn hB.1 hC.1 (hi hB.2.1 hC.2.1 h)
    have h₁ : (⋃ B ∈ ℬ, A ∩ B).Finite := hℬ.biUnion fun B hB ↦ L.isAD.2 hA hB.1 fun he ↦
      (he ▸ hB.2.2).false
    have h₂ : {z ∈ A | i z ≤ i (L.lim A)}.Finite := by
      refine Set.Finite.of_injOn (f := i) (t := Iic (i (L.lim A))) (fun z hz ↦ hz.2)
        (hi.mono fun z hz ↦ hcl A hA h hz.1) (finite_Iic _)
    refine ((h₁.union h₂).union (toFinite {x, y})).subset fun z ⟨hz, hzc⟩ ↦ ?_
    have hzD := hcl A hA h hz
    by_contra hn
    have hn₁ := fun h ↦ hn (Or.inl (Or.inl h))
    have hn₂ := fun h ↦ hn (Or.inl (Or.inr h))
    have hn₃ := fun h ↦ hn (Or.inr h)
    refine hzc (hc _ (fun he ↦ hn₃ (Or.inl (hi hzD hx he))) (fun he ↦ hn₃ (Or.inr (hi hzD hy he)))
      _ (not_le.mp fun hle ↦ hn₂ ⟨hz, hle⟩) ⟨A, hA, h, rfl, z, hz, rfl⟩ ?_)
    rintro k hk ⟨B, hB, hBD, rfl, w, hw, hwz⟩
    have hwz' : w = z := hi (hcl B hB hBD hw) hzD hwz
    exact hn₁ (mem_iUnion₂.mpr ⟨B, ⟨hB, hBD, hk⟩, hz, hwz' ▸ hw⟩)
  have ho (b : Bool) : IsOpen ({z ∈ D | c (i z) = b} : Set (Space L)) := by
    refine isOpen_iff.mpr fun A hA h ↦ (key A hA h.1).subset fun z hz ↦ ⟨hz.1, fun he ↦ ?_⟩
    exact hz.2 ⟨hcl A hA h.1 hz.1, he.trans h.2⟩
  refine ⟨_, _, ho true, ho false, ⟨hx, hcx⟩, ⟨hy, hcy⟩, disjoint_left.mpr fun z h₁ h₂ ↦ ?_⟩
  exact Bool.noConfusion (h₁.2.symm.trans h₂.2)

/-- A sequential, sequentially compact Hausdorff space need not be a Baire space. -/
theorem exists_sequential_seqCompact_t2_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ KCSquare X ∧ SeqCompactSpace X ∧
      CountablyCompactSpace X ∧ SequentialSpace X ∧ CountablyTightSpace X ∧ ¬ BaireSpace X := by
  obtain ⟨L⟩ := exists_limits
  exact ⟨Space L, inferInstance, inferInstance, kcSquare_of_t2Space, inferInstance, inferInstance,
    inferInstance,
    CompactHausdorff.sequential_countablyTight, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.FamilyLimits
