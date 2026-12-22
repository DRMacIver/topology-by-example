/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NovakCones
public import TopologyByExample.Spaces.TinyBundle012
import TopologyByExample.Theorems.SparseTwin023
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.TinyBundle033
import Mathlib.Data.W.Cardinal
import Mathlib.Topology.ExtremallyDisconnected

/-!
# An anticompact space with countably compact square that is not Baire

Choose at most `𝔠` distinct free ultrafilters on `ℕ`, called marks, in a closed set `K`, and give
each a finite sequence of naturals as its level, so that every relatively open nonempty set of free
ultrafilters in `K` contains marks of every level. The level of other ultrafilters is empty.

* Two sequences of ultrafilters have limits along a common free ultrafilter which, unless the
  sequence is constant on a large set, are not marks: only `𝔠` free ultrafilters lead to marks.
* Close the marks under a choice of such limits. The result `E` has at most `𝔠` points. Infinite
  closed subsets of `βℕ` have `2 ^ 𝔠` points, so the compact subsets of `E` are finite.
* Refine the topology of `E`: a neighbourhood of a point need only contain the nearby points
  whose level extends its level. The square of `E` is countably compact, the space is semiregular,
  and the sets of points with level of length at least `n` are dense open sets with empty
  intersection.
* The marks can be chosen in every infinite set, with `K = βℕ`. They can also be countably many:
  take an irreducible map from a closed set `K` of free ultrafilters onto the interval, and one
  point in the fibre of each point of a countable set. Then the space is separable.

In the first case, the sets with one or two points of `E`, as a subspace of the finite subsets of
`E`, form an anticompact, countably compact, locally path connected space that is not a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.NovakSquare

open NovakAccumulation

/-! ### The marks -/

/-- Marks with prescribed levels: at most `𝔠` distinct free ultrafilters in a closed set, such that
every set of naturals in a free ultrafilter of the closed set is in marks of every level. -/
structure Marks where
  /-- The indices. -/
  ι : Type
  /-- The marks. -/
  mark : ι → Ultrafilter ℕ
  /-- The level of the mark with a given index. -/
  lv : ι → List ℕ
  /-- The closed set. -/
  K : Set (Ultrafilter ℕ)
  isClosed : IsClosed K
  mem_K : ∀ i, mark i ∈ K
  injective : Function.Injective mark
  mk_le : #ι ≤ continuum
  free : ∀ i, mark i ∉ principals
  dense : ∀ S : Set ℕ, ∀ u ∈ K, u ∉ principals → S ∈ u → ∀ l, ∃ i, S ∈ mark i ∧ lv i = l

namespace Marks

variable (M : Marks)

theorem mk_marks : #(range M.mark) ≤ continuum :=
  mk_range_le.trans M.mk_le

open Classical in
/-- The level of an ultrafilter: prescribed for the marks, the empty sequence otherwise. -/
def level (u : Ultrafilter ℕ) : List ℕ :=
  if h : ∃ i, M.mark i = u then M.lv h.choose else []

theorem level_mark (i : M.ι) : M.level (M.mark i) = M.lv i := by
  have h : ∃ j, M.mark j = M.mark i := ⟨i, rfl⟩
  rw [level, dite_eq_left h, M.injective h.choose_spec]

theorem level_eq_nil {u : Ultrafilter ℕ} (h : u ∉ range M.mark) : M.level u = [] :=
  dite_eq_right h

/-! ### Limits along free ultrafilters -/

theorem mem_bind {p : Ultrafilter ℕ} {x : ℕ → Ultrafilter ℕ} {S : Set ℕ} :
    S ∈ p.bind x ↔ {i | S ∈ x i} ∈ p := Iff.rfl

/-- A sequence is constant or has disjoint supports on an infinite set of indices. -/
theorem exists_thin (x : ℕ → Ultrafilter ℕ) : ∃ θ : ℕ → ℕ, Function.Injective θ ∧
    ((∃ u, ∀ i, x (θ i) = u) ∨ ∃ A : ℕ → Set ℕ, (∀ i, A i ∈ x (θ i)) ∧
      Pairwise fun i j ↦ Disjoint (A i) (A j)) := by
  by_cases h : (range x).Infinite
  · obtain ⟨p, A, hp, hA, hd⟩ := NovakDisjointSupports.exists_disjoint_supports h
    choose θ hθ using hp
    refine ⟨θ, fun i j hij ↦ ?_, Or.inr ⟨A, fun i ↦ (hθ i).symm ▸ hA i, hd⟩⟩
    by_contra hne
    have hpp : p i = p j := (hθ i).symm.trans ((congrArg x hij).trans (hθ j))
    have := Ultrafilter.nonempty_of_mem (inter_mem (hA i) (hpp ▸ hA j))
    exact this.ne_empty (hd hne).inter_eq
  · have := (not_infinite.mp h).to_subtype
    obtain ⟨⟨u, hu⟩, hf⟩ := Finite.exists_infinite_fiber (rangeFactorization x)
    let e := (infinite_coe_iff.mp hf).natEmbedding
    refine ⟨fun i ↦ (e i).val, Subtype.val_injective.comp e.injective, Or.inl ⟨u, fun i ↦ ?_⟩⟩
    exact congrArg Subtype.val (e i).property

/-- Different ultrafilters give different limits of a sequence with disjoint supports. -/
theorem bind_injective {x : ℕ → Ultrafilter ℕ} {A : ℕ → Set ℕ} (hA : ∀ i, A i ∈ x i)
    (hd : Pairwise fun i j ↦ Disjoint (A i) (A j)) :
    Function.Injective fun p : Ultrafilter ℕ ↦ p.bind x := by
  intro p q hpq
  refine Ultrafilter.ext fun S ↦ ?_
  have h : {i | (⋃ j ∈ S, A j) ∈ x i} = S := by
    ext i
    constructor
    · intro hi
      by_contra hiS
      obtain ⟨n, hn, hnA⟩ := Ultrafilter.nonempty_of_mem (inter_mem hi (hA i))
      obtain ⟨j, hj, hnj⟩ := mem_iUnion₂.mp hn
      exact disjoint_left.mp (hd fun h : i = j ↦ hiS (h ▸ hj)) hnA hnj
    · exact fun hi ↦ mem_of_superset (hA i) (subset_biUnion_of_mem (u := A) hi)
  have h' : (⋃ j ∈ S, A j) ∈ p.bind x ↔ (⋃ j ∈ S, A j) ∈ q.bind x := by
    rw [show p.bind x = q.bind x from hpq]
  rwa [mem_bind, mem_bind, h] at h'

/-- Only `𝔠` ultrafilters lead a thin nonconstant sequence to a mark. -/
theorem mk_bad (x : ℕ → Ultrafilter ℕ) (h : (∃ u, ∀ i, x i = u) ∨ ∃ A : ℕ → Set ℕ,
    (∀ i, A i ∈ x i) ∧ Pairwise fun i j ↦ Disjoint (A i) (A j)) :
    #{p : Ultrafilter ℕ | p.bind x ∈ range M.mark ∧ ¬ ∀ i, x i = p.bind x} ≤ continuum := by
  rcases h with ⟨u, hu⟩ | ⟨A, hA, hd⟩
  · have he : {p : Ultrafilter ℕ | p.bind x ∈ range M.mark ∧ ¬ ∀ i, x i = p.bind x} = ∅ := by
      refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ hp.2 fun i ↦ (hu i).trans ?_
      refine Ultrafilter.ext fun S ↦ ?_
      rw [mem_bind]
      simp only [hu]
      constructor
      · exact fun hS ↦ mem_of_superset univ_mem fun _ _ ↦ hS
      · exact fun hS ↦ (Ultrafilter.nonempty_of_mem hS).choose_spec
    rw [he]
    exact (Cardinal.mk_eq_zero _).le.trans zero_le
  · refine (mk_le_of_injective (β := range M.mark) (f := fun p ↦ ⟨p.val.bind x, p.property.1⟩)
      fun p q h ↦ ?_).trans M.mk_marks
    exact Subtype.ext (bind_injective hA hd (congrArg Subtype.val h))

/-- Two sequences of ultrafilters have a common cluster point whose coordinates are marks only if
the sequences take these values there. -/
theorem exists_limits (x y : ℕ → Ultrafilter ℕ) : ∃ a b : Ultrafilter ℕ,
    ∀ V V' : Set (Ultrafilter ℕ), IsOpen V → IsOpen V' → a ∈ V → b ∈ V' →
      ∃ᶠ i in atTop, x i ∈ V ∧ y i ∈ V' ∧ (a ∈ range M.mark → x i = a) ∧
        (b ∈ range M.mark → y i = b) := by
  obtain ⟨θ, hθ, hx⟩ := exists_thin x
  obtain ⟨η, hη, hy⟩ := exists_thin (y ∘ θ)
  let x' (i : ℕ) := x (θ (η i))
  let y' (i : ℕ) := y (θ (η i))
  have hx' : (∃ u, ∀ i, x' i = u) ∨ ∃ A : ℕ → Set ℕ,
      (∀ i, A i ∈ x' i) ∧ Pairwise fun i j ↦ Disjoint (A i) (A j) := by
    rcases hx with ⟨u, hu⟩ | ⟨A, hA, hd⟩
    · exact Or.inl ⟨u, fun i ↦ hu _⟩
    · exact Or.inr ⟨A ∘ η, fun i ↦ hA _, fun i j hij ↦ hd (hη.ne hij)⟩
  obtain ⟨p, hp, hpn⟩ : ∃ p : Ultrafilter ℕ, p ∈ principalsᶜ ∧
      p ∉ {p : Ultrafilter ℕ | p.bind x' ∈ range M.mark ∧ ¬ ∀ i, x' i = p.bind x'} ∪
        {p : Ultrafilter ℕ | p.bind y' ∈ range M.mark ∧ ¬ ∀ i, y' i = p.bind y'} := by
    refine not_subset.mp fun h ↦ ?_
    have := (mk_le_mk_of_subset h).trans
      ((mk_union_le _ _).trans (add_le_add (M.mk_bad x' hx') (M.mk_bad y' hy)))
    rw [cardinal_remainder, continuum_add_self] at this
    exact (cantor _).not_ge this
  have hfree {S : Set ℕ} (hS : S ∈ p) : S.Infinite := by
    intro hf
    obtain ⟨n, -, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hf hS
    exact hp ⟨n, hn.symm⟩
  have hnear (z : ℕ → Ultrafilter ℕ) {V : Set (Ultrafilter ℕ)} (hV : IsOpen V)
      (hz : p.bind z ∈ V) : {i | z i ∈ V} ∈ p := by
    obtain ⟨_, ⟨S, rfl⟩, hS, hSV⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hz hV
    exact mem_of_superset (mem_bind.mp hS) fun i hi ↦ hSV hi
  have hmark (z : ℕ → Ultrafilter ℕ)
      (hz : p ∉ {p : Ultrafilter ℕ | p.bind z ∈ range M.mark ∧ ¬ ∀ i, z i = p.bind z}) (i : ℕ)
      (h : p.bind z ∈ range M.mark) : z i = p.bind z := by
    by_contra hn
    exact hz ⟨h, fun h' ↦ hn (h' i)⟩
  refine ⟨p.bind x', p.bind y', fun V V' hV hV' ha hb ↦ Nat.frequently_atTop_iff_infinite.mpr ?_⟩
  refine ((hfree (inter_mem (hnear x' hV ha) (hnear y' hV' hb))).image
    (hθ.comp hη).injOn).mono ?_
  rintro _ ⟨i, ⟨h₁, h₂⟩, rfl⟩
  exact ⟨h₁, h₂, hmark x' (fun h ↦ hpn (Or.inl h)) i, hmark y' (fun h ↦ hpn (Or.inr h)) i⟩

/-! ### The closure under limits -/

/-- The first of the chosen limits. -/
def lim₁ (x y : ℕ → Ultrafilter ℕ) : Ultrafilter ℕ := (M.exists_limits x y).choose

/-- The second of the chosen limits. -/
def lim₂ (x y : ℕ → Ultrafilter ℕ) : Ultrafilter ℕ := (M.exists_limits x y).choose_spec.choose

/-- The branching of the trees of iterated limits: two sequences of subtrees at a limit. -/
def Branch : M.ι ⊕ Bool → Type
  | .inl _ => Empty
  | .inr _ => ℕ ⊕ ℕ

/-- The ultrafilter given by a tree of iterated limits. -/
def eval : WType M.Branch → Ultrafilter ℕ
  | ⟨.inl i, _⟩ => M.mark i
  | ⟨.inr false, f⟩ => M.lim₁ (fun n ↦ eval (f (.inl n))) fun n ↦ eval (f (.inr n))
  | ⟨.inr true, f⟩ => M.lim₂ (fun n ↦ eval (f (.inl n))) fun n ↦ eval (f (.inr n))

/-- The marks and their iterated limits. -/
def points : Set (Ultrafilter ℕ) := range M.eval

theorem mk_points : #M.points ≤ continuum := by
  refine mk_range_le.trans (WType.cardinalMk_le_of_le ?_)
  have h (a : M.ι ⊕ Bool) : continuum ^ #(M.Branch a) ≤ continuum := by
    rcases a with i | b
    · change continuum ^ #Empty ≤ continuum
      rw [Cardinal.mk_eq_zero, power_zero]
      exact one_lt_aleph0.le.trans aleph0_le_continuum
    · change continuum ^ #(ℕ ⊕ ℕ) ≤ continuum
      rw [mk_denumerable, continuum_power_aleph0]
  refine (Cardinal.sum_le_sum _ (fun _ ↦ continuum) h).trans ?_
  rw [Cardinal.sum_const', mk_sum, lift_id, lift_id]
  refine mul_le_of_le aleph0_le_continuum (add_le_of_le aleph0_le_continuum M.mk_le ?_) le_rfl
  exact (mk_le_aleph0 (α := Bool)).trans aleph0_le_continuum

theorem mark_mem (i : M.ι) : M.mark i ∈ M.points :=
  ⟨⟨.inl i, fun e ↦ nomatch e⟩, by simp [eval]⟩

theorem lim_mem {x y : ℕ → Ultrafilter ℕ} (hx : ∀ i, x i ∈ M.points) (hy : ∀ i, y i ∈ M.points) :
    M.lim₁ x y ∈ M.points ∧ M.lim₂ x y ∈ M.points := by
  choose s hs using hx
  choose t ht using hy
  let f : ℕ ⊕ ℕ → WType M.Branch := Sum.elim s t
  refine ⟨⟨⟨.inr false, f⟩, ?_⟩, ⟨⟨.inr true, f⟩, ?_⟩⟩ <;> simp [eval, f, hs, ht]

/-- The marks and their iterated limits, with the refined topology. -/
def Space : Type := M.points

/-- The ultrafilter of a point. -/
def point {M : Marks} (x : M.Space) : Ultrafilter ℕ := Subtype.val x

variable {M}

theorem point_injective : Function.Injective (point (M := M)) := Subtype.val_injective

instance : TopologicalSpace M.Space where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ point x ∈ V ∧
    ∀ y, point y ∈ V → List.IsSuffix (M.level (point x)) (M.level (point y)) → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter := by
    rintro U W hU hW x ⟨hxU, hxW⟩
    obtain ⟨V, hV, hxV, h⟩ := hU x hxU
    obtain ⟨V', hV', hxV', h'⟩ := hW x hxW
    exact ⟨V ∩ V', hV.inter hV', ⟨hxV, hxV'⟩, fun y hy hl ↦ ⟨h y hy.1 hl, h' y hy.2 hl⟩⟩
  isOpen_sUnion := by
    rintro S hS x ⟨U, hU, hx⟩
    obtain ⟨V, hV, hxV, h⟩ := hS U hU x hx
    exact ⟨V, hV, hxV, fun y hy hl ↦ ⟨U, hU, h y hy hl⟩⟩

theorem isOpen_iff {U : Set M.Space} : IsOpen U ↔ ∀ x ∈ U, ∃ V : Set (Ultrafilter ℕ),
    IsOpen V ∧ point x ∈ V ∧
      ∀ y, point y ∈ V → List.IsSuffix (M.level (point x)) (M.level (point y)) → y ∈ U :=
  Iff.rfl

theorem continuous_point : Continuous (point (M := M)) :=
  continuous_def.mpr fun V hV ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hV, hx, fun _ hy _ ↦ hy⟩

instance : T2Space M.Space := T2Space.of_injective_continuous point_injective continuous_point

instance : AnticompactSpace M.Space where
  finite_of_isCompact K hK := by
    refine Finite.of_finite_image ?_ point_injective.injOn
    by_contra hi
    have h := NovakDisjointSupports.cardinal_infinite_closed
      (hK.image continuous_point).isClosed hi
    have h' : #(point '' K) ≤ continuum := (mk_le_mk_of_subset (by
      rintro _ ⟨x, -, rfl⟩
      exact x.property)).trans M.mk_points
    exact (cantor _).not_ge (h ▸ h')

/-- Two sequences have a common cluster point. -/
theorem exists_cluster (x y : ℕ → M.Space) : ∃ a b : M.Space, ∀ U W : Set M.Space, IsOpen U →
    IsOpen W → a ∈ U → b ∈ W → ∃ᶠ i in atTop, x i ∈ U ∧ y i ∈ W := by
  have hm := M.lim_mem (x := fun i ↦ point (x i)) (y := fun i ↦ point (y i))
    (fun i ↦ (x i).property) fun i ↦ (y i).property
  have hl := (M.exists_limits (fun i ↦ point (x i)) fun i ↦ point (y i)).choose_spec.choose_spec
  refine ⟨⟨_, hm.1⟩, ⟨_, hm.2⟩, fun U W hU hW ha hb ↦ ?_⟩
  obtain ⟨V, hV, haV, h⟩ := isOpen_iff.mp hU _ ha
  obtain ⟨V', hV', hbV, h'⟩ := isOpen_iff.mp hW _ hb
  have hlev {u v : Ultrafilter ℕ} (h : u ∈ range M.mark → v = u) :
      List.IsSuffix (M.level u) (M.level v) := by
    by_cases hu : u ∈ range M.mark
    · rw [h hu]
    · rw [M.level_eq_nil hu]
      exact List.nil_suffix
  exact (hl V V' hV hV' haV hbV).mono fun i hi ↦
    ⟨h _ hi.1 (hlev hi.2.2.1), h' _ hi.2.1 (hlev hi.2.2.2)⟩

/-- The points of level at least `n`. -/
def tail (n : ℕ) : Set M.Space := {x | n ≤ (M.level (point x)).length}

theorem isOpen_tail (n : ℕ) : IsOpen (tail (M := M) n) :=
  isOpen_iff.mpr fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ hl ↦ le_trans hx hl.length_le⟩

/-- A chosen limit of free ultrafilters is free. -/
theorem lim_notMem_principals {x y : ℕ → Ultrafilter ℕ} (hx : ∀ i, x i ∉ principals)
    (hy : ∀ i, y i ∉ principals) : M.lim₁ x y ∉ principals ∧ M.lim₂ x y ∉ principals := by
  have hl := (M.exists_limits x y).choose_spec.choose_spec
  have hpure {u : Ultrafilter ℕ} {n : ℕ} (h : {n} ∈ u) : u ∈ principals := by
    obtain ⟨m, -, hm⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) h
    exact ⟨m, hm.symm⟩
  constructor
  · rintro ⟨n, hn⟩
    have hmem : {n} ∈ M.lim₁ x y := hn ▸ mem_singleton n
    obtain ⟨i, hi⟩ := (hl _ univ (ultrafilter_isOpen_basic {n}) isOpen_univ hmem
      (mem_univ _)).exists
    exact hx i (hpure hi.1)
  · rintro ⟨n, hn⟩
    have hmem : {n} ∈ M.lim₂ x y := hn ▸ mem_singleton n
    obtain ⟨i, hi⟩ := (hl univ _ isOpen_univ (ultrafilter_isOpen_basic {n}) (mem_univ _)
      hmem).exists
    exact hy i (hpure hi.2.1)

variable (M) in
theorem eval_notMem_principals : ∀ t : WType M.Branch, M.eval t ∉ principals
  | ⟨.inl i, _⟩ => by rw [eval]; exact M.free i
  | ⟨.inr false, f⟩ => by
    rw [eval]
    exact (M.lim_notMem_principals (fun _ ↦ eval_notMem_principals _)
      fun _ ↦ eval_notMem_principals _).1
  | ⟨.inr true, f⟩ => by
    rw [eval]
    exact (M.lim_notMem_principals (fun _ ↦ eval_notMem_principals _)
      fun _ ↦ eval_notMem_principals _).2

theorem lim_mem_K {x y : ℕ → Ultrafilter ℕ} (hx : ∀ i, x i ∈ M.K) (hy : ∀ i, y i ∈ M.K) :
    M.lim₁ x y ∈ M.K ∧ M.lim₂ x y ∈ M.K := by
  have hl := (M.exists_limits x y).choose_spec.choose_spec
  constructor
  · by_contra h
    obtain ⟨i, hi⟩ := (hl _ univ M.isClosed.isOpen_compl isOpen_univ h (mem_univ _)).exists
    exact hi.1 (hx i)
  · by_contra h
    obtain ⟨i, hi⟩ := (hl univ _ isOpen_univ M.isClosed.isOpen_compl (mem_univ _) h).exists
    exact hi.2.1 (hy i)

variable (M) in
theorem eval_mem_K : ∀ t : WType M.Branch, M.eval t ∈ M.K
  | ⟨.inl i, _⟩ => by rw [eval]; exact M.mem_K i
  | ⟨.inr false, f⟩ => by
    rw [eval]
    exact (lim_mem_K (fun _ ↦ eval_mem_K _) fun _ ↦ eval_mem_K _).1
  | ⟨.inr true, f⟩ => by
    rw [eval]
    exact (lim_mem_K (fun _ ↦ eval_mem_K _) fun _ ↦ eval_mem_K _).2

/-- The point given by a mark. -/
def ofMark (i : M.ι) : M.Space := ⟨M.mark i, M.mark_mem i⟩

/-- A neighbourhood of a point contains marks of every level extending that of the point. -/
theorem exists_mark_mem {U : Set M.Space} (hU : IsOpen U) {x : M.Space} (hx : x ∈ U) {l : List ℕ}
    (hl : List.IsSuffix (M.level (point x)) l) : ∃ i, ofMark i ∈ U ∧ M.lv i = l := by
  obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.mp hU x hx
  obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hxV hV
  obtain ⟨t, ht⟩ := x.property
  obtain ⟨i, hi, hil⟩ := M.dense A (point x) (ht.subst (M.eval_mem_K t))
    (ht.subst (motive := (· ∉ principals)) (M.eval_notMem_principals t)) hA l
  exact ⟨i, h _ (hAV hi) ((M.level_mark i).trans hil ▸ hl), hil⟩

theorem exists_mem_level {U : Set M.Space} (hU : IsOpen U) {x : M.Space} (hx : x ∈ U) {l : List ℕ}
    (hl : List.IsSuffix (M.level (point x)) l) : ∃ y ∈ U, M.level (point y) = l := by
  obtain ⟨i, hi, hil⟩ := exists_mark_mem hU hx hl
  exact ⟨_, hi, (M.level_mark i).trans hil⟩

/-- The space is separable if there are only countably many marks. -/
theorem separableSpace [Countable M.ι] : SeparableSpace M.Space :=
  ⟨range ofMark, countable_range _, dense_iff_inter_open.mpr fun _ hU ⟨_, hx⟩ ↦
    let ⟨i, hi, _⟩ := exists_mark_mem hU hx (List.suffix_refl _)
    ⟨_, hi, mem_range_self i⟩⟩

theorem dense_tail (n : ℕ) : Dense (tail (M := M) n) := by
  refine dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨y, hy, hl⟩ := exists_mem_level hU hx
    (List.suffix_append (List.replicate n 0) (M.level (point x)))
  refine ⟨y, hy, ?_⟩
  change n ≤ (M.level (point y)).length
  rw [hl, List.length_append, List.length_replicate]
  exact Nat.le_add_right _ _

/-- The points near a point whose level extends its level. -/
def basic (S : Set ℕ) (l : List ℕ) : Set M.Space :=
  {y | S ∈ point y ∧ List.IsSuffix l (M.level (point y))}

theorem isOpen_basic (S : Set ℕ) (l : List ℕ) : IsOpen (basic (M := M) S l) :=
  isOpen_iff.mpr fun _ hx ↦ ⟨_, ultrafilter_isOpen_basic S, hx.1, fun _ hy hl ↦
    ⟨hy, hx.2.trans hl⟩⟩

/-- The basic open sets are regular open: a point whose level is properly extended by `l` has
nearby points whose levels are not comparable with `l`. -/
theorem interior_closure_basic (S : Set ℕ) (l : List ℕ) :
    interior (closure (basic (M := M) S l)) = basic S l := by
  refine Subset.antisymm (fun x hx ↦ ?_) (interior_maximal subset_closure (isOpen_basic S l))
  have hcl : closure (basic (M := M) S l) ⊆ {y | S ∈ point y} := by
    refine closure_minimal (fun _ hy ↦ hy.1) ?_
    exact (ultrafilter_isClosed_basic S).preimage continuous_point
  have hcomp {y : M.Space} (hy : y ∈ closure (basic S l)) :
      List.IsSuffix l (M.level (point y)) ∨ List.IsSuffix (M.level (point y)) l := by
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ (isOpen_basic univ (M.level (point y)))
      ⟨univ_mem, List.suffix_refl _⟩
    exact List.suffix_or_suffix_of_suffix hz'.2 hz.2
  refine ⟨hcl (interior_subset hx), ?_⟩
  by_contra hl
  have hs := (hcomp (interior_subset hx)).resolve_left hl
  obtain ⟨t, ht⟩ := hs
  have htn : t ≠ [] := by
    rintro rfl
    exact hl (ht ▸ List.suffix_refl _)
  obtain ⟨t', a, rfl⟩ := (List.eq_nil_or_concat t).resolve_left htn
  obtain ⟨y, hy, hyl⟩ := exists_mem_level isOpen_interior hx
    (List.suffix_cons (a + 1) (M.level (point x)))
  have hal : List.IsSuffix (a :: M.level (point x)) l := ⟨t', by simpa using ht⟩
  have hya : List.IsSuffix (a :: M.level (point x)) (M.level (point y)) ∨
      List.IsSuffix (M.level (point y)) (a :: M.level (point x)) := by
    rcases hcomp (interior_subset hy) with h | h
    · exact Or.inl (hal.trans h)
    · exact List.suffix_or_suffix_of_suffix hal h
  rw [hyl] at hya
  have he : a :: M.level (point x) = (a + 1) :: M.level (point x) := by
    rcases hya with h | h
    · exact h.eq_of_length rfl
    · exact (h.eq_of_length rfl).symm
  exact absurd (List.cons.inj he).1 (Nat.succ_ne_self a).symm

/-- The space is not a Baire space. -/
theorem not_baireSpace [Nonempty M.ι] : ¬ BaireSpace M.Space := by
  intro _
  have : Nonempty M.Space := ‹Nonempty M.ι›.map ofMark
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat (isOpen_tail (M := M)) dense_tail).nonempty
  exact (M.level (point x)).length.not_succ_le_self (mem_iInter.mp hx _)

instance : SemiregularSpace M.Space where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun x W hx hW ↦ ?_
    · exact (show interior (closure s) = s from hs) ▸ isOpen_interior
    · obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.mp hW x hx
      obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hxV hV
      exact ⟨basic A (M.level (point x)), interior_closure_basic _ _, ⟨hA, List.suffix_refl _⟩,
        fun y hy ↦ h y (hAV hy.1) hy.2⟩

/-- The square of the space is countably compact. -/
instance : CountablyCompactSpace (M.Space × M.Space) := by
  refine isCountablyCompact_univ_iff.mp <|
    isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun B _ hB ↦ ?_
  let f := hB.natEmbedding
  obtain ⟨a, b, hab⟩ := exists_cluster (fun i ↦ (f i).val.1) fun i ↦ (f i).val.2
  refine ⟨(a, b), mem_univ _, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  obtain ⟨V, W, hV, haV, hW, hbW, h⟩ := mem_nhds_prod_iff'.mp hU
  have hi := Nat.frequently_atTop_iff_infinite.mp (hab V W hV hW haV hbW)
  have hs : {i | (f i).val = (a, b)}.Subsingleton := fun i hi j hj ↦
    f.injective (Subtype.ext (hi.trans hj.symm))
  obtain ⟨i, hi, hn⟩ := hi.exists_notMem_finite hs.finite
  exact ⟨(f i).val, ⟨h ⟨hi.1, hi.2⟩, (f i).property⟩, hn⟩

end Marks

/-! ### Marks in every set -/

/-- An infinite set of naturals and a finite sequence. -/
abbrev Code : Type := {S : Set ℕ // S.Infinite} × List ℕ

theorem exists_surjective_code :
    ∃ f : NovakRecursion.Index continuum.{0} → Code, Function.Surjective f := by
  have : Nonempty Code := ⟨⟨univ, infinite_univ⟩, []⟩
  have h : #Code ≤ #(NovakRecursion.Index continuum.{0}) := by
    rw [mk_ord_toType, mk_prod, lift_id, lift_id]
    refine mul_le_of_le aleph0_le_continuum ((mk_subtype_le _).trans ?_)
      (mk_le_aleph0.trans aleph0_le_continuum)
    rw [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨g⟩ := h
  exact ⟨Function.invFun g.toFun, Function.invFun_surjective g.injective⟩

/-- An enumeration of the codes. -/
def codeOf : NovakRecursion.Index continuum.{0} → Code := exists_surjective_code.choose

theorem codeOf_surjective : Function.Surjective codeOf := exists_surjective_code.choose_spec

theorem le_mk_basic (i : NovakRecursion.Index continuum.{0}) :
    continuum ≤ #{u : Ultrafilter ℕ | (codeOf i).1.val ∈ u ∧ u ∉ principals} := by
  let S : Set ℕ := (codeOf i).1.val
  let P : Family := ⟨pure '' S, S.to_countable.image _,
    (codeOf i).1.property.image Ultrafilter.pure_injective.injOn⟩
  refine ((cantor _).le.trans (cardinal_eligible P).ge).trans (mk_le_mk_of_subset fun u hu ↦ ?_)
  refine ⟨closure_minimal ?_ (ultrafilter_isClosed_basic S) hu.1, fun h ↦ hu.2 (Or.inr h)⟩
  rintro _ ⟨n, hn, rfl⟩
  exact hn

/-- The marks. -/
def mark : NovakRecursion.Index continuum.{0} → Ultrafilter ℕ :=
  NovakRecursion.points continuum aleph0_le_continuum id
    (fun i ↦ {u | (codeOf i).1.val ∈ u ∧ u ∉ principals}) le_mk_basic

theorem mark_injective : Function.Injective mark :=
  NovakRecursion.points_injective continuum aleph0_le_continuum id _ le_mk_basic

theorem mem_mark (i : NovakRecursion.Index continuum.{0}) :
    (codeOf i).1.val ∈ mark i ∧ mark i ∉ principals :=
  (NovakRecursion.points_spec continuum aleph0_le_continuum id _ le_mk_basic i).1

/-- Marks of every level in every infinite set of naturals. -/
def allMarks : Marks where
  ι := NovakRecursion.Index continuum.{0}
  mark := mark
  lv i := (codeOf i).2
  K := univ
  isClosed := isClosed_univ
  mem_K _ := mem_univ _
  injective := mark_injective
  mk_le := (mk_ord_toType _).le
  free i := (mem_mark i).2
  dense S u _ hu hS l := by
    have hi : S.Infinite := by
      intro hf
      obtain ⟨m, -, hm⟩ := Ultrafilter.eq_pure_of_finite_mem hf hS
      exact hu ⟨m, hm.symm⟩
    obtain ⟨i, hi⟩ := codeOf_surjective (⟨S, hi⟩, l)
    refine ⟨i, ?_, by rw [hi]⟩
    have := (mem_mark i).1
    rwa [hi] at this

instance : Nonempty allMarks.ι := ⟨(codeOf_surjective (⟨univ, infinite_univ⟩, [])).choose⟩

/-! ### Countably many marks -/

/-- Points can be chosen from countably many infinite sets without repetition. -/
theorem exists_injective_choice {ι X : Type*} [Countable ι] (A : ι → Set X)
    (hA : ∀ i, (A i).Infinite) : ∃ f : ι → X, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  obtain ⟨e, he⟩ := exists_injective_nat ι
  have h (i : ι) (g : ∀ j, e j < e i → X) : ∃ x ∈ A i, ∀ j hj, x ≠ g j hj := by
    have hf : {j | e j < e i}.Finite := (finite_Iio (e i)).preimage he.injOn
    have := hf.to_subtype
    obtain ⟨x, hx, hxg⟩ := (hA i).exists_notMem_finite
      (finite_range fun j : {j | e j < e i} ↦ g j.val j.property)
    exact ⟨x, hx, fun j hj h ↦ hxg ⟨⟨j, hj⟩, h.symm⟩⟩
  have hw : WellFounded fun j i ↦ e j < e i := InvImage.wf e wellFounded_lt
  let f : ι → X := hw.fix fun i g ↦ (h i g).choose
  have hf (i : ι) : f i ∈ A i ∧ ∀ j, e j < e i → f i ≠ f j := by
    have h' : f i = (h i fun j _ ↦ f j).choose := hw.fix_eq _ i
    rw [h']
    exact (h i fun j _ ↦ f j).choose_spec
  refine ⟨f, fun i j hij ↦ ?_, fun i ↦ (hf i).1⟩
  rcases lt_trichotomy (e i) (e j) with hl | hl | hl
  · exact ((hf j).2 i hl hij.symm).elim
  · exact he hl
  · exact ((hf i).2 j hl hij).elim

/-- A map from the free ultrafilters onto the interval. -/
theorem exists_surjective_interval : ∃ φ : Ultrafilter ℕ → unitInterval, Continuous φ ∧
    ∀ x, ∃ u ∉ principals, φ u = x := by
  let q (n : ℕ) : unitInterval := denseSeq unitInterval n.unpair.1
  refine ⟨Ultrafilter.extend q, continuous_ultrafilter_extend q, fun x ↦ ?_⟩
  have hn : (comap q (𝓝 x) ⊓ cofinite).NeBot := by
    refine inf_neBot_iff.mpr fun s hs t ht ↦ ?_
    obtain ⟨U, hU, hUs⟩ := mem_comap.mp hs
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
    obtain ⟨_, hm, m, rfl⟩ := (denseRange_denseSeq unitInterval).inter_open_nonempty V hV ⟨x, hxV⟩
    have hi : (range fun k ↦ Nat.pair m k).Infinite :=
      infinite_range_of_injective fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hi.exists_notMem_finite ht
    refine ⟨_, hUs (hVU ?_), not_not.mp hk⟩
    simpa [q] using hm
  let u := Ultrafilter.of (comap q (𝓝 x) ⊓ cofinite)
  have hu := Ultrafilter.of_le (comap q (𝓝 x) ⊓ cofinite)
  refine ⟨u, ?_, ultrafilter_extend_eq_iff.mpr (map_le_iff_le_comap.mpr (hu.trans inf_le_left))⟩
  rintro ⟨n, hn⟩
  have h : ({n}ᶜ : Set ℕ) ∈ u := hu (mem_inf_of_right (finite_singleton n).compl_mem_cofinite)
  exact (hn ▸ h : ({n}ᶜ : Set ℕ) ∈ (pure n : Ultrafilter ℕ)) rfl

/-- Countably many marks: preimages of disjoint countable dense subsets of the interval under an
irreducible map from a closed set of free ultrafilters. -/
theorem exists_countable_marks : ∃ M : Marks, Countable M.ι ∧ Nonempty M.ι := by
  obtain ⟨φ, hφ, hsurj⟩ := exists_surjective_interval
  have hP : IsClosed principalsᶜ := by
    refine isOpen_compl_iff.mp ?_
    rw [compl_compl]
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨{u | {n} ∈ u}, fun u hu ↦ ?_, ultrafilter_isOpen_basic _, mem_singleton n⟩
    obtain ⟨m, -, hm⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) hu
    exact ⟨m, hm.symm⟩
  have := isCompact_iff_compactSpace.mp hP.isCompact
  let ψ (u : ↥principalsᶜ) : unitInterval := φ u.val
  have hψ : Continuous ψ := hφ.comp continuous_subtypeVal
  obtain ⟨E, hE, hEψ, hmin⟩ := exists_compact_surjective_zorn_subset hψ fun x ↦
    let ⟨u, hu, h⟩ := hsurj x
    ⟨⟨u, hu⟩, h⟩
  let B := countableBasis unitInterval
  have hB (i : B × List ℕ) : i.1.val.Infinite :=
    infinite_of_mem_nhds _ ((isOpen_of_mem_countableBasis i.1.property).mem_nhds
      (nonempty_of_mem_countableBasis i.1.property).choose_spec)
  have : Countable B := (countable_countableBasis unitInterval).to_subtype
  obtain ⟨d, hd, hdB⟩ := exists_injective_choice (fun i : B × List ℕ ↦ i.1.val) hB
  choose m hmE hm using fun i ↦ (hEψ.ge (mem_univ (d i)) : d i ∈ ψ '' E)
  refine ⟨{
    ι := B × List ℕ
    mark i := (m i).val
    lv i := i.2
    K := Subtype.val '' E
    isClosed := ((isCompact_iff_compactSpace.mpr hE).image continuous_subtypeVal).isClosed
    mem_K i := mem_image_of_mem _ (hmE i)
    injective i j h := hd ((hm i).symm.trans ((congrArg ψ (Subtype.ext h)).trans (hm j)))
    mk_le := mk_le_aleph0.trans aleph0_le_continuum
    free i := (m i).property
    dense := ?_ }, inferInstance, ?_⟩
  · rintro S _ ⟨u, hu, rfl⟩ - hS l
    let F : Set E := {v | S ∉ v.val.val}
    have hF : IsClosed F := isOpen_compl_iff.mp <| by
      have h := (ultrafilter_isOpen_basic S).preimage
        (continuous_subtypeVal.comp (continuous_subtypeVal (p := (· ∈ E))))
      convert h using 1
      ext v
      simp [F]
    have hne := hmin F (fun h ↦ (h.ge (mem_univ ⟨u, hu⟩) : S ∉ u.val) hS) hF
    obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).mp hne
    have hc : IsClosed (E.domRestrict ψ '' F) :=
      (hF.isCompact.image (hψ.comp continuous_subtypeVal)).isClosed
    obtain ⟨b, hb, -, hbF⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open
      hx hc.isOpen_compl
    refine ⟨(⟨b, hb⟩, l), ?_, rfl⟩
    by_contra h
    exact hbF (hdB (⟨b, hb⟩, l)) ⟨⟨_, hmE _⟩, h, hm _⟩
  · obtain ⟨b, hb, -⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open
      (mem_univ 0) isOpen_univ
    exact ⟨⟨b, hb⟩, []⟩

/-- An anticompact, countably compact, semiregular, separable Hausdorff space need not be a Baire
space. -/
theorem exists_countablyCompact_semiregular_separable_t2_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), AnticompactSpace X ∧ CountablyCompactSpace X ∧
      SemiregularSpace X ∧ SeparableSpace X ∧ T2Space X ∧ KCSquare X ∧ KCSpace X ∧
      UniqueSequentialLimitsSpace X ∧ ¬ BaireSpace X := by
  obtain ⟨M, _, _⟩ := exists_countable_marks
  have : Nonempty M.Space := ‹Nonempty M.ι›.map Marks.ofMark
  have hc : CountablyCompactSpace M.Space :=
    countablyCompactSpace_of_prod_left (Y := M.Space)
  have hk : KCSquare M.Space := kcSquare_of_t2Space
  have hk' : KCSpace M.Space := kcSpace_of_kcSquare
  exact ⟨M.Space, inferInstance, inferInstance, hc, inferInstance, M.separableSpace, inferInstance,
    hk, hk', uniqueSequentialLimitsSpace_of_kcSpace, M.not_baireSpace⟩

/-! ### Sets with one or two points -/

open FiniteSubsetsNonBaire NovakCones

/-- The space given by marks in every set. -/
abbrev Space : Type := allMarks.Space

/-- The sets with one or two points. -/
def Twos : Set (Fin Space) := range fun p : Space × Space ↦ two p.1 p.2

theorem single_mem_twos (x : Space) : single x ∈ Twos :=
  ⟨(x, x), Subtype.ext (by simp [two, single])⟩

instance : CountablyCompactSpace Twos := by
  have hc : Continuous fun p : Space × Space ↦ two p.1 p.2 := by
    refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    obtain ⟨U, hU, hpU, hUW⟩ := FiniteSubsetsNonBaire.isOpen_iff.mp hW _ hp
    have h := two_mem_box.mp hpU
    exact ⟨U ×ˢ U, fun q hq ↦ hUW (two_mem_box.mpr ⟨hq.2, hq.1⟩), hU.prod hU, h.2, h.1⟩
  refine isCountablyCompact_iff_countablyCompactSpace.mp ?_
  rw [Twos, ← image_univ]
  exact (isCountablyCompact_univ_iff.mpr inferInstance).image hc

instance : AnticompactSpace Twos where
  finite_of_isCompact _ hK := (AnticompactSpace.finite_of_isCompact _
    (hK.image continuous_subtypeVal)).of_finite_image Subtype.val_injective.injOn

/-- The sets with one or two points inside a given set are joined by paths of such sets. -/
theorem joinedIn {U : Set Space} {s t : Twos} (hs : s.val ∈ box U) (ht : t.val ∈ box U) :
    JoinedIn (Subtype.val ⁻¹' box U) s t := by
  have hj {a b : Twos} (h : a.val.val ⊆ b.val.val) (ha : a.val ∈ box U) (hb : b.val ∈ box U) :
      JoinedIn (Subtype.val ⁻¹' box U) a b :=
    (IsInducing.subtypeVal.specializes_iff.mp (specializes_of_subset h)).joinedIn ha hb
  obtain ⟨x, hx⟩ := s.val.property
  obtain ⟨y, hy⟩ := t.val.property
  let q (z : Space) : Twos := ⟨single z, single_mem_twos z⟩
  let r : Twos := ⟨two x y, mem_range_self (x, y)⟩
  have hx' : x ∈ U := hs hx
  have hy' : y ∈ U := ht hy
  have hr : r.val ∈ box U := two_mem_box.mpr ⟨hy', hx'⟩
  have h₁ : JoinedIn (Subtype.val ⁻¹' box U) (q x) s :=
    hj (Finset.singleton_subset_iff.mpr hx) (single_mem_box.mpr hx') hs
  have h₂ : JoinedIn (Subtype.val ⁻¹' box U) (q y) t :=
    hj (Finset.singleton_subset_iff.mpr hy) (single_mem_box.mpr hy') ht
  have h₃ : JoinedIn (Subtype.val ⁻¹' box U) (q x) r :=
    hj (by simp [q, r, two, single]) (single_mem_box.mpr hx') hr
  have h₄ : JoinedIn (Subtype.val ⁻¹' box U) (q y) r :=
    hj (by simp [q, r, two, single]) (single_mem_box.mpr hy') hr
  exact (h₁.symm.trans h₃).trans (h₄.symm.trans h₂)

instance : LocallyPathConnectedSpace Twos := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun s W hW ↦ ?_
  refine isOpen_iff_forall_mem_open.mpr fun t ht ↦ ?_
  have ht : JoinedIn W s t := ht
  obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.mp hW
  obtain ⟨U, hU, htU, hUW⟩ := FiniteSubsetsNonBaire.isOpen_iff.mp hW' _ ht.target_mem
  refine ⟨Subtype.val ⁻¹' box U, fun r hr ↦ ?_, (isOpen_box hU).preimage continuous_subtypeVal, htU⟩
  exact ht.trans ((joinedIn htU hr).mono (preimage_mono hUW))

/-- An anticompact, countably compact, locally path connected space need not be a Baire space. -/
theorem exists_anticompact_locallyPathConnected_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), AnticompactSpace X ∧ CountablyCompactSpace X ∧
      CountablyParacompactSpace X ∧ CountablyMetacompactSpace X ∧ LocallyPathConnectedSpace X ∧
      LocallyConnectedSpace X ∧ ¬ BaireSpace X :=
  ⟨Twos, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, fun _ ↦ Marks.not_baireSpace (M := allMarks) <|
      baireSpace_of_subspace (P := Twos) (by rintro _ ⟨x, rfl⟩; exact single_mem_twos x)⟩

end TopologyByExample.OpenProblems.Solutions.NovakSquare
