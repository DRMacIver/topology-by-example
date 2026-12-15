/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Interval.Set.Infinite

/-!
# A deleted plank with edges

Start from the deleted product `(ℝ* × ℕ*) \ {(∞, ∞)}`, where `ℝ*` is the one-point
compactification of the discrete reals and `ℕ*` that of the discrete naturals. Its vertices are
`iso d n`, the column limits `top d = (d, ∞)` and the row ends `side n = (∞, n)`. Add isolated
*edge* points: `up (some d) n` joining `iso d n` to `iso d (n + 1)`, `up none n` joining `side n` to
`side (n + 1)`, and `link d` joining `iso d 0` to `side 0`. Every open set containing a vertex
must contain its incident edges.

* A continuous real function agrees at the two ends of each edge, and the column limits are
  limits of their columns; hence it is constant.
* The bounded row bands and the columns have compact closed neighbourhoods.
* The countable cover by the complement of the row ends and the row bands has no locally
  finite open refinement: the members through the row ends `side n` contain cofinitely many
  points of their rows, so some column `d` meets them all near `top d`.

The declarations are in the namespace `TopologyByExample.EdgedPlank`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.EdgedPlank

/-- The points of the space. -/
inductive P : Type where
  /-- An isolated vertex `(d, n)`. -/
  | iso (d : ℝ) (n : ℕ) : P
  /-- The column limit `(d, ∞)`. -/
  | top (d : ℝ) : P
  /-- The row end `(∞, n)`. -/
  | side (n : ℕ) : P
  /-- The vertical edge from level `n` to level `n + 1` (`none` for the column at infinity). -/
  | up (d : Option ℝ) (n : ℕ) : P
  /-- The edge from `iso d 0` to `side 0`. -/
  | link (d : ℝ) : P

/-- The requirement an open set `O` must meet at each of its points. -/
def Req (O : Set P) : P → Prop
  | .iso d n => P.up (some d) n ∈ O ∧ (∀ k, n = k + 1 → P.up (some d) k ∈ O) ∧
      (n = 0 → P.link d ∈ O)
  | .top d => ∃ k, ∀ m, k ≤ m → P.iso d m ∈ O
  | .side n => P.up none n ∈ O ∧ (∀ k, n = k + 1 → P.up none k ∈ O) ∧
      (n = 0 → ∀ d, P.link d ∈ O) ∧ ∃ G : Finset ℝ, ∀ d ∉ G, P.iso d n ∈ O
  | .up _ _ => True
  | .link _ => True

theorem reqMono {O O' : Set P} (h : O ⊆ O') {x : P} (hx : Req O x) : Req O' x := by
  cases x with
  | iso d n => exact ⟨h hx.1, fun k hk ↦ h (hx.2.1 k hk), fun hn ↦ h (hx.2.2 hn)⟩
  | top d =>
    obtain ⟨k, hk⟩ := hx
    exact ⟨k, fun m hm ↦ h (hk m hm)⟩
  | side n =>
    obtain ⟨h1, h2, h3, G, hG⟩ := hx
    exact ⟨h h1, fun k hk ↦ h (h2 k hk), fun hn d ↦ h (h3 hn d), G, fun d hd ↦ h (hG d hd)⟩
  | up _ _ => trivial
  | link _ => trivial

theorem reqInter {O₁ O₂ : Set P} {x : P} (h₁ : Req O₁ x) (h₂ : Req O₂ x) :
    Req (O₁ ∩ O₂) x := by
  cases x with
  | iso d n => exact ⟨⟨h₁.1, h₂.1⟩, fun k hk ↦ ⟨h₁.2.1 k hk, h₂.2.1 k hk⟩,
      fun hn ↦ ⟨h₁.2.2 hn, h₂.2.2 hn⟩⟩
  | top d =>
    obtain ⟨k₁, hk₁⟩ := h₁
    obtain ⟨k₂, hk₂⟩ := h₂
    exact ⟨max k₁ k₂, fun m hm ↦ ⟨hk₁ m (le_of_max_le_left hm), hk₂ m (le_of_max_le_right hm)⟩⟩
  | side n =>
    obtain ⟨a₁, b₁, c₁, G₁, hG₁⟩ := h₁
    obtain ⟨a₂, b₂, c₂, G₂, hG₂⟩ := h₂
    refine ⟨⟨a₁, a₂⟩, fun k hk ↦ ⟨b₁ k hk, b₂ k hk⟩, fun hn d ↦ ⟨c₁ hn d, c₂ hn d⟩,
      G₁ ∪ G₂, fun d hd ↦ ?_⟩
    rw [Finset.mem_union, not_or] at hd
    exact ⟨hG₁ d hd.1, hG₂ d hd.2⟩
  | up _ _ => trivial
  | link _ => trivial

instance : TopologicalSpace P where
  IsOpen O := ∀ x ∈ O, Req O x
  isOpen_univ x _ := by
    cases x with
    | iso d n => exact ⟨trivial, fun _ _ ↦ trivial, fun _ ↦ trivial⟩
    | top d => exact ⟨0, fun _ _ ↦ trivial⟩
    | side n => exact ⟨trivial, fun _ _ ↦ trivial, fun _ _ ↦ trivial, ∅, fun _ _ ↦ trivial⟩
    | up _ _ => trivial
    | link _ => trivial
  isOpen_inter O₁ O₂ h₁ h₂ x hx := reqInter (h₁ x hx.1) (h₂ x hx.2)
  isOpen_sUnion S hS x hx := by
    obtain ⟨O, hO, hxO⟩ := mem_sUnion.1 hx
    exact reqMono (subset_sUnion_of_mem hO) (hS O hO x hxO)

theorem isOpenIff (O : Set P) : IsOpen O ↔ ∀ x ∈ O, Req O x := Iff.rfl

theorem reqOfOpen {O : Set P} (hO : IsOpen O) {x : P} (hx : x ∈ O) : Req O x := hO x hx

/-! ### Strong connectedness -/

theorem eqOfForces (f : C(P, ℝ)) {u e : P} (h : ∀ O : Set P, IsOpen O → u ∈ O → e ∈ O) :
    f u = f e := by
  by_contra hne
  have hpos : 0 < dist (f e) (f u) := dist_pos.2 (Ne.symm hne)
  have := h _ (Metric.isOpen_ball.preimage f.continuous) (Metric.mem_ball_self hpos)
  exact lt_irrefl _ (Metric.mem_ball.1 this)

theorem tendstoTop (d : ℝ) : Tendsto (fun m ↦ P.iso d m) atTop (𝓝 (P.top d)) := by
  refine tendsto_nhds.2 fun O hO hx ↦ ?_
  obtain ⟨k, hk⟩ := reqOfOpen hO hx
  exact eventually_atTop.2 ⟨k, hk⟩

theorem sideUp (n : ℕ) (O : Set P) (hO : IsOpen O) (h : P.side n ∈ O) : P.up none n ∈ O :=
  (reqOfOpen (x := P.side n) hO h).1

theorem sideDown (k : ℕ) (O : Set P) (hO : IsOpen O) (h : P.side (k + 1) ∈ O) :
    P.up none k ∈ O :=
  (reqOfOpen (x := P.side (k + 1)) hO h).2.1 k rfl

theorem sideLink (d : ℝ) (O : Set P) (hO : IsOpen O) (h : P.side 0 ∈ O) : P.link d ∈ O :=
  (reqOfOpen (x := P.side 0) hO h).2.2.1 rfl d

theorem isoUp (d : ℝ) (n : ℕ) (O : Set P) (hO : IsOpen O) (h : P.iso d n ∈ O) :
    P.up (some d) n ∈ O :=
  (reqOfOpen (x := P.iso d n) hO h).1

theorem isoDown (d : ℝ) (k : ℕ) (O : Set P) (hO : IsOpen O) (h : P.iso d (k + 1) ∈ O) :
    P.up (some d) k ∈ O :=
  (reqOfOpen (x := P.iso d (k + 1)) hO h).2.1 k rfl

theorem isoLink (d : ℝ) (O : Set P) (hO : IsOpen O) (h : P.iso d 0 ∈ O) : P.link d ∈ O :=
  (reqOfOpen (x := P.iso d 0) hO h).2.2 rfl

theorem stronglyConnectedSpace : StronglyConnectedSpace P := by
  suffices h : ∀ f : C(P, ℝ), ∀ x, f x = f (P.side 0) from
    ⟨fun f x y ↦ (h f x).trans (h f y).symm⟩
  intro f
  have hside : ∀ n, f (P.side n) = f (P.side 0) := by
    intro n
    induction n with
    | zero => rfl
    | succ k ih => rw [eqOfForces f (sideDown k), ← eqOfForces f (sideUp k), ih]
  have hlink : ∀ d, f (P.link d) = f (P.side 0) := fun d ↦ (eqOfForces f (sideLink d)).symm
  have hiso : ∀ d n, f (P.iso d n) = f (P.side 0) := by
    intro d n
    induction n with
    | zero => rw [eqOfForces f (isoLink d), hlink]
    | succ k ih => rw [eqOfForces f (isoDown d k), ← eqOfForces f (isoUp d k), ih]
  intro x
  cases x with
  | iso d n => exact hiso d n
  | top d =>
    have h1 := (f.continuous.tendsto _).comp (tendstoTop d)
    have h2 : Tendsto (fun m ↦ f (P.iso d m)) atTop (𝓝 (f (P.side 0))) := by
      simp only [hiso]; exact tendsto_const_nhds
    exact tendsto_nhds_unique h1 h2
  | side n => exact hside n
  | up d n =>
    cases d with
    | none => rw [← eqOfForces f (sideUp n), hside]
    | some d => rw [← eqOfForces f (isoUp d n), hiso]
  | link d => exact hlink d

/-! ### Local compactness -/

/-- The band of the first `N + 2` rows. -/
def inBand (N : ℕ) : P → Prop
  | .iso _ n => n ≤ N + 1
  | .top _ => False
  | .side n => n ≤ N + 1
  | .up _ n => n ≤ N
  | .link _ => True

/-- The open row `n` with its incident edges. -/
def inRow (n : ℕ) : P → Prop
  | .iso _ m => m = n
  | .top _ => False
  | .side m => m = n
  | .up _ m => m = n ∨ m + 1 = n
  | .link _ => n = 0

theorem isOpenRow (n : ℕ) : IsOpen {x | inRow n x} := by
  intro x hx
  cases x with
  | iso d m =>
    change m = n at hx
    subst hx
    exact ⟨Or.inl rfl, fun k hk ↦ Or.inr hk.symm, fun hm ↦ hm⟩
  | top d => exact hx.elim
  | side m =>
    change m = n at hx
    subst hx
    exact ⟨Or.inl rfl, fun k hk ↦ Or.inr hk.symm, fun hm _ ↦ hm, ∅, fun _ _ ↦ rfl⟩
  | up _ _ => trivial
  | link _ => trivial

theorem rowSubBand (n : ℕ) : {x | inRow n x} ⊆ {x | inBand n x} := by
  intro x hx
  cases x with
  | iso d m => change m ≤ n + 1; change m = n at hx; omega
  | top d => exact hx.elim
  | side m => change m ≤ n + 1; change m = n at hx; omega
  | up _ m => change m ≤ n; change m = n ∨ m + 1 = n at hx; omega
  | link _ => trivial

theorem isClosedBand (N : ℕ) : IsClosed {x | inBand N x} := by
  rw [← isOpen_compl_iff]
  intro x hx
  change ¬ inBand N x at hx
  cases x with
  | iso d n =>
    change ¬ n ≤ N + 1 at hx
    refine ⟨fun h ↦ ?_, fun k hk h ↦ ?_, fun hn ↦ absurd hn (by omega)⟩
    · change n ≤ N at h; omega
    · change k ≤ N at h; omega
  | top d =>
    refine ⟨N + 2, fun m hm h ↦ ?_⟩
    change m ≤ N + 1 at h; omega
  | side n =>
    change ¬ n ≤ N + 1 at hx
    refine ⟨fun h ↦ ?_, fun k hk h ↦ ?_, fun hn ↦ absurd hn (by omega), ∅, fun d _ h ↦ ?_⟩
    · change n ≤ N at h; omega
    · change k ≤ N at h; omega
    · change n ≤ N + 1 at h; omega
  | up _ _ => trivial
  | link _ => trivial

theorem isCompactBand (N : ℕ) : IsCompact {x | inBand N x} := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hmem : ∀ x, inBand N x → ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hcov hx)
  have hI : ∀ n : Fin (N + 2), ∃ i, P.side n ∈ U i := fun n ↦
    hmem _ (show (n : ℕ) ≤ N + 1 from Nat.lt_succ_iff.1 n.isLt)
  choose I hI using hI
  have hG : ∀ n : Fin (N + 2), ∃ G : Finset ℝ, ∀ d ∉ G, P.iso d n ∈ U (I n) := fun n ↦
    (reqOfOpen (hU _) (hI n)).2.2.2
  choose G hG using hG
  have hJ : ∀ n : Fin (N + 2), ∀ d ∈ G n, ∃ i, P.iso d n ∈ U i := fun n d _ ↦
    hmem _ (show (n : ℕ) ≤ N + 1 from Nat.lt_succ_iff.1 n.isLt)
  choose J hJ using hJ
  refine ⟨Finset.univ.image I ∪ Finset.univ.biUnion fun n ↦ (G n).attach.image
    fun d ↦ J n d.val d.property, ?_⟩
  -- every point of the band in an iso position is covered
  have hiso : ∀ d n, n ≤ N + 1 → ∃ i ∈ Finset.univ.image I ∪ Finset.univ.biUnion fun n ↦
      (G n).attach.image fun d ↦ J n d.val d.property, P.iso d n ∈ U i := by
    intro d n hn
    let n' : Fin (N + 2) := ⟨n, Nat.lt_succ_iff.2 hn⟩
    by_cases hd : d ∈ G n'
    · exact ⟨J n' d hd, Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨n', Finset.mem_univ _,
        Finset.mem_image.2 ⟨⟨d, hd⟩, Finset.mem_attach _ _, rfl⟩⟩), hJ n' d hd⟩
    · exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
        hG n' d hd⟩
  intro x hx
  rw [mem_iUnion₂]
  cases x with
  | iso d n =>
    obtain ⟨i, hi, h⟩ := hiso d n hx
    exact ⟨i, hi, h⟩
  | top d => exact hx.elim
  | side n =>
    let n' : Fin (N + 2) := ⟨n, Nat.lt_succ_iff.2 hx⟩
    exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)), hI n'⟩
  | up d n =>
    change n ≤ N at hx
    cases d with
    | none =>
      let n' : Fin (N + 2) := ⟨n, by omega⟩
      exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
        (reqOfOpen (hU _) (hI n')).1⟩
    | some d =>
      obtain ⟨i, hi, hx⟩ := hiso d n (by omega)
      exact ⟨i, hi, (reqOfOpen (hU _) hx).1⟩
  | link d =>
    let n' : Fin (N + 2) := ⟨0, by omega⟩
    exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
      (reqOfOpen (hU _) (hI n')).2.2.1 rfl d⟩

/-- The closed column `d`. -/
def inCol (d : ℝ) : P → Prop
  | .iso d' _ => d' = d
  | .top d' => d' = d
  | .up (some d') _ => d' = d
  | _ => False

/-- The open column `d` without its bottom vertex. -/
def inColTail (d : ℝ) : P → Prop
  | .iso d' m => d' = d ∧ 1 ≤ m
  | .top d' => d' = d
  | .up (some d') _ => d' = d
  | _ => False

theorem isOpenColTail (d : ℝ) : IsOpen {x | inColTail d x} := by
  intro x hx
  cases x with
  | iso d' m =>
    obtain ⟨rfl, hm⟩ := hx
    exact ⟨rfl, fun _ _ ↦ rfl, fun h ↦ absurd h (by omega)⟩
  | top d' =>
    change d' = d at hx
    subst hx
    exact ⟨1, fun m hm ↦ ⟨rfl, hm⟩⟩
  | side _ => exact hx.elim
  | up _ _ => trivial
  | link _ => trivial

theorem colTailSubCol (d : ℝ) : {x | inColTail d x} ⊆ {x | inCol d x} := by
  intro x hx
  cases x with
  | iso d' m => exact hx.1
  | top d' => exact hx
  | side _ => exact hx.elim
  | up d' _ => cases d' with
    | none => exact hx.elim
    | some d' => exact hx
  | link _ => exact hx.elim

theorem isClosedCol (d : ℝ) : IsClosed {x | inCol d x} := by
  rw [← isOpen_compl_iff]
  intro x hx
  change ¬ inCol d x at hx
  cases x with
  | iso d' n =>
    change ¬ d' = d at hx
    exact ⟨hx, fun _ _ ↦ hx, fun _ h ↦ h⟩
  | top d' =>
    change ¬ d' = d at hx
    exact ⟨0, fun _ _ ↦ hx⟩
  | side n =>
    refine ⟨fun h ↦ h, fun _ _ h ↦ h, fun _ _ h ↦ h, {d}, fun d' hd' h ↦ ?_⟩
    exact hd' (Finset.mem_singleton.2 h)
  | up _ _ => trivial
  | link _ => trivial

theorem isCompactCol (d : ℝ) : IsCompact {x | inCol d x} := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hmem : ∀ x, inCol d x → ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hcov hx)
  obtain ⟨i₀, hi₀⟩ := hmem (P.top d) rfl
  obtain ⟨k, hk⟩ := reqOfOpen (hU i₀) hi₀
  have hJ : ∀ m, ∃ i, P.iso d m ∈ U i := fun m ↦ hmem _ rfl
  choose J hJ using hJ
  refine ⟨insert i₀ ((Finset.range k).image J), ?_⟩
  have hiso : ∀ m, ∃ i ∈ insert i₀ ((Finset.range k).image J), P.iso d m ∈ U i := by
    intro m
    by_cases hm : m < k
    · exact ⟨J m, Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_range.2 hm)),
        hJ m⟩
    · exact ⟨i₀, Finset.mem_insert_self _ _, hk m (not_lt.1 hm)⟩
  intro x hx
  rw [mem_iUnion₂]
  cases x with
  | iso d' m =>
    change d' = d at hx
    subst hx
    obtain ⟨i, hi, h⟩ := hiso m
    exact ⟨i, hi, h⟩
  | top d' =>
    change d' = d at hx
    subst hx
    exact ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  | side _ => exact hx.elim
  | up d' m =>
    cases d' with
    | none => exact hx.elim
    | some d' =>
      change d' = d at hx
      subst hx
      obtain ⟨i, hi, hx⟩ := hiso m
      exact ⟨i, hi, (reqOfOpen (hU _) hx).1⟩
  | link _ => exact hx.elim

theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace P := by
  rw [locallyRelativelyCompactSpace_iff_closed]
  have hrow : ∀ n x, inRow n x → ∃ K ∈ 𝓝 x, IsClosed K ∧ IsCompact K := fun n x hx ↦
    ⟨_, mem_of_superset ((isOpenRow n).mem_nhds hx) (rowSubBand n), isClosedBand n,
      isCompactBand n⟩
  intro x
  cases x with
  | iso d n => exact hrow n _ rfl
  | top d => exact ⟨_, mem_of_superset ((isOpenColTail d).mem_nhds rfl) (colTailSubCol d),
      isClosedCol d, isCompactCol d⟩
  | side n => exact hrow n _ rfl
  | up d n => exact hrow n _ (Or.inl rfl)
  | link d => exact hrow 0 _ rfl

/-! ### Failure of countable paracompactness -/

/-- The complement of the row ends. -/
def offSide : Set P := {x | ∀ n, x ≠ P.side n}

/-- The row `n` with all edges. -/
def rowSet (n : ℕ) : Set P := {x | match x with
  | .iso _ m => m = n
  | .top _ => False
  | .side m => m = n
  | .up _ _ => True
  | .link _ => True}

theorem isOpenOffSide : IsOpen offSide := by
  intro x hx
  cases x with
  | iso d n => exact ⟨fun _ h ↦ P.noConfusion h, fun _ _ _ h ↦ P.noConfusion h,
      fun _ _ h ↦ P.noConfusion h⟩
  | top d => exact ⟨0, fun _ _ _ h ↦ P.noConfusion h⟩
  | side n => exact absurd rfl (hx n)
  | up _ _ => trivial
  | link _ => trivial

theorem isOpenRowSet (n : ℕ) : IsOpen (rowSet n) := by
  intro x hx
  cases x with
  | iso d m => exact ⟨trivial, fun _ _ ↦ trivial, fun _ ↦ trivial⟩
  | top d => exact hx.elim
  | side m =>
    change m = n at hx
    subst hx
    exact ⟨trivial, fun _ _ ↦ trivial, fun _ _ ↦ trivial, ∅, fun _ _ ↦ rfl⟩
  | up _ _ => trivial
  | link _ => trivial

theorem notCountablyParacompactSpace : ¬ CountablyParacompactSpace P := by
  rintro ⟨h⟩
  let 𝒰 : Set (Set P) := insert offSide (range rowSet)
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : ∃ n, x = P.side n
    · obtain ⟨n, rfl⟩ := hx
      exact mem_sUnion.2 ⟨rowSet n, mem_insert_of_mem _ ⟨n, rfl⟩, rfl⟩
    · push Not at hx
      exact mem_sUnion.2 ⟨offSide, mem_insert _ _, hx⟩
  obtain ⟨V, hVo, hVcov, hlf, hVref⟩ := h 𝒰 ((countable_range _).insert _)
    (by
      rintro u (rfl | ⟨n, rfl⟩)
      · exact isOpenOffSide
      · exact isOpenRowSet n) hcov
  have hv : ∀ n, ∃ v ∈ V, P.side n ∈ v := fun n ↦ mem_sUnion.1 (hVcov ▸ mem_univ (P.side n))
  choose v hvV hsv using hv
  have hvrow : ∀ n, v n ⊆ rowSet n := by
    intro n
    obtain ⟨u, hu, hvu⟩ := hVref _ (hvV n)
    rcases hu with rfl | ⟨m, rfl⟩
    · exact absurd rfl (hvu (hsv n) n)
    · have hm : n = m := hvu (hsv n)
      subst hm
      exact hvu
  have hinj : Function.Injective fun n ↦ (⟨v n, hvV n⟩ : V) := by
    intro n m hnm
    have : P.side n ∈ v m := by
      have := congrArg Subtype.val hnm
      simp only at this
      rw [← this]
      exact hsv n
    exact hvrow m this
  have hG : ∀ n, ∃ G : Finset ℝ, ∀ d ∉ G, P.iso d n ∈ v n := fun n ↦
    (reqOfOpen (hVo _ (hvV n)) (hsv n)).2.2.2
  choose G hG using hG
  obtain ⟨d, hd⟩ : ∃ d : ℝ, ∀ n, d ∉ G n := by
    by_contra hcon
    push Not at hcon
    have : (univ : Set ℝ).Countable :=
      (countable_iUnion fun n ↦ (G n).countable_toSet).mono fun d _ ↦ by
        obtain ⟨n, hn⟩ := hcon d
        exact mem_iUnion.2 ⟨n, hn⟩
    exact Cardinal.not_countable_real this
  obtain ⟨t, ht, hfin⟩ := hlf (P.top d)
  obtain ⟨O, hOt, hO, hdO⟩ := mem_nhds_iff.1 ht
  obtain ⟨k, hk⟩ := reqOfOpen hO hdO
  have hsub : Ici k ⊆ (fun n ↦ (⟨v n, hvV n⟩ : V)) ⁻¹' {w : V | ((w : Set P) ∩ t).Nonempty} :=
    fun n hn ↦ ⟨P.iso d n, hG n d (hd n), hOt (hk n hn)⟩
  have hfin' := (hfin.preimage hinj.injOn).subset hsub
  exact (Set.Ici_infinite k) hfin'

end TopologyByExample.EdgedPlank
