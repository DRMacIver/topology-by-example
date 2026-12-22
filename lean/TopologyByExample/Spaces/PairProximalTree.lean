/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.UniformSpace.DiscreteUniformity
import all TopologyByExample.Theorems.PointGames

/-!
# A proximal space with no embedding in a topological W-group

The countable subsets of a tree of height ω₁ are augmented with a countable
sum of one-point compactifications for each branch. Different branches
overlap countably, enough to control all recurrent coordinates in a play.
Within one branch, a neighbourhood strategy in an ambient group cannot
control the differences between the apexes and their isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.ProximalTree

/-- A branch through the tree of sequences of natural numbers of countable length. -/
abbrev Branch := OmegaOne → ℕ

/-- The level and the initial segment padded with zeros. -/
abbrev Node := OmegaOne × Branch

/-- The node of a given branch at a given level. -/
def node (b : Branch) (a : OmegaOne) : Node := (a, fun i ↦ if i < a then b i else 0)

private theorem nodes_countable {b c : Branch} (h : b ≠ c) :
    (range (node b) ∩ range (node c)).Countable := by
  obtain ⟨a, ha⟩ := Function.ne_iff.mp h
  refine ((OmegaOne.countable_Iic a).image (node b)).mono ?_
  rintro _ ⟨⟨i, rfl⟩, j, hj⟩
  have : j = i := congrArg Prod.fst hj
  subst j
  refine ⟨i, mem_Iic.mpr (le_of_not_gt fun hi ↦ ha ?_), rfl⟩
  simpa [node, hi] using congrFun (congrArg Prod.snd hj.symm) a

/-- Every level permits an enumeration of the preceding levels including itself. -/
theorem enums (a : OmegaOne) : ∃ e : ℕ → OmegaOne, Iic a ⊆ range e := by
  have := (OmegaOne.countable_Iic a).to_subtype
  have : Nonempty (Iic a) := ⟨⟨a, mem_Iic.mpr le_rfl⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Iic a)
  exact ⟨Subtype.val ∘ e, fun i hi ↦ (he ⟨i, hi⟩).imp fun _ h ↦ congrArg Subtype.val h⟩

/-- The labels which switch off the node at level a in successive components. -/
def label (a : OmegaOne) : ℕ → OmegaOne := (enums a).choose

/-- Countable sets of nodes, and one-point compactifications indexed by branch and row. -/
inductive Point
  /-- A vector of countable support. -/
  | small (S : Set Node) (h : S.Countable)
  /-- The apex for a row, or an isolated point with the indicated label. -/
  | high (b : Branch) (n : ℕ) (t : Option OmegaOne)

open Point

instance : Nonempty Point := ⟨small ∅ countable_empty⟩

instance : Nontrivial Point :=
  ⟨small ∅ countable_empty, high (fun _ ↦ 0) 0 none, by simp⟩

/-- The node coordinates taking value one at each point. -/
def supp : Point → Set Node
  | small S _ => S
  | high b n t => {j | j ∈ range (node b) ∧ t ≠ some (label j.1 n)}

/-- Coordinates of the product defining the topology. -/
inductive Key
  /-- The bit on a node of the tree. -/
  | tree (j : Node)
  /-- The component index in a given branch. -/
  | tag (b : Branch)
  /-- The bit distinguishing a given label in a branch. -/
  | bit (b : Branch) (i : OmegaOne)

/-- Discrete coordinate values. -/
inductive Code
  /-- The default value. -/
  | off
  /-- A positive bit or a row number. -/
  | on (n : ℕ)

instance : UniformSpace Code := ⊥

open Classical in
/-- All coordinate values of a point. -/
def read (x : Point) : Key → Code
  | .tree j => if j ∈ supp x then .on 0 else .off
  | .tag c => match x with
    | small _ _ => .off
    | high b n _ => if b = c then .on n else .off
  | .bit c i => match x with
    | small _ _ => .off
    | high b _ t => if b = c ∧ t = some i then .on 0 else .off

instance : UniformSpace Point := UniformSpace.comap read inferInstance

private theorem inducing : IsInducing read := ⟨rfl⟩

private theorem tendsto_read {J : Type} {l : Filter J} {s : J → Point} {x : Point}
    (h : ∀ k, ∀ᶠ n in l, read (s n) k = read x k) : Tendsto s l (𝓝 x) :=
  inducing.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun k ↦
    tendsto_const_nhds.congr' ((h k).mono fun _ hn ↦ hn.symm))

private theorem near_apex (b : Branch) (n : ℕ) (k : Key) :
    ∃ t : OmegaOne, ∀ u : Option OmegaOne, u ≠ some t →
      read (high b n u) k = read (high b n none) k := by
  cases k with
  | tree j =>
    refine ⟨label j.1 n, fun u h ↦ ?_⟩
    by_cases hj : j ∈ range (node b)
    · rw [read, read, ite_eq_left (show j ∈ supp (high b n u) from ⟨hj, h⟩),
        ite_eq_left (show j ∈ supp (high b n none) from ⟨hj, by simp⟩)]
    simp [read, supp, hj]
  | tag c => exact ⟨⊥, fun _ _ ↦ rfl⟩
  | bit c i => exact ⟨i, fun u h ↦ by simp [read, h]⟩

private theorem apex (b : Branch) (n : ℕ) :
    Tendsto (fun i ↦ high b n (some i)) cofinite (𝓝 (high b n none)) := by
  apply tendsto_read
  intro k
  obtain ⟨t, ht⟩ := near_apex b n k
  exact (show ∀ᶠ i in cofinite, i ≠ t from
    (eventually_cofinite_ne t)).mono fun _ hi ↦ ht _ (mt Option.some.inj hi)

private def own : Point → Set Key
  | small _ _ => ∅
  | high b _ none => {.tag b}
  | high b _ (some i) => {.tag b, .bit b i}

private theorem own_finite (x : Point) : (own x).Finite := by
  cases x with
  | small => exact finite_empty
  | high b n t => cases t <;> simp [own]

open Classical in
private def common (x y : Point) : Set Node :=
  match x, y with
  | high b _ _, high c _ _ => if b = c then ∅ else supp x ∩ supp y
  | _, _ => supp x ∩ supp y

private theorem common_countable (x y : Point) : (common x y).Countable := by
  cases x with
  | small S h => exact h.mono inter_subset_left
  | high b n t =>
    cases y with
    | small S h => exact h.mono inter_subset_right
    | high c m u =>
      by_cases he : b = c
      · simp [common, he]
      simp only [common, ite_eq_right he]
      apply (nodes_countable he).mono
      intro j h
      exact ⟨h.1.1, h.2.1⟩

private def watch (x y : Point) : Set Key := own x ∪ Key.tree '' common x y

private theorem watch_countable (x y : Point) : (watch x y).Countable :=
  (own_finite x).countable.union ((common_countable x y).image _)

private def Stable (s : ℕ → Point) (z : Point) : Prop :=
  ∀ i j k, k ∈ watch (s i) (s j) → ∀ᶠ m in atTop, read (s m) k = read z k

private theorem tag_high (x : Point) (b : Branch) (n : ℕ) :
    read x (.tag b) = .on n ↔ ∃ t, x = high b n t := by
  cases x with
  | small => simp [read]
  | high c m t => simp [read, ite_eq_iff]

private theorem stable_tag {s : ℕ → Point} {z : Point} (hs : Stable s z) (b : Branch) :
    (∀ᶠ m in atTop, read (s m) (.tag b) = .off) ∨
      ∃ n, ∀ᶠ m in atTop, ∃ t, s m = high b n t := by
  by_cases h : ∀ m, read (s m) (.tag b) = .off
  · exact .inl (Eventually.of_forall h)
  push Not at h
  obtain ⟨i, hi⟩ := h
  have ho : Key.tag b ∈ own (s i) := by
    cases he : s i with
    | small => simp [he, read] at hi
    | high c n t =>
      have : c = b := by simpa [he, read] using hi
      cases t <;> simp [own, this]
  have h := hs i i _ (.inl ho)
  cases he : read z (.tag b) with
  | off => exact .inl (h.mono fun _ hm ↦ hm.trans he)
  | «on» n => exact .inr ⟨n, h.mono fun _ hm ↦ (tag_high _ _ _).mp (hm.trans he)⟩

private theorem stable_bit {s : ℕ → Point} {z : Point} (hs : Stable s z)
    (b : Branch) (i : OmegaOne) :
    ∃ c, ∀ᶠ m in atTop, read (s m) (.bit b i) = c := by
  by_cases h : ∀ m, read (s m) (.bit b i) = .off
  · exact ⟨_, Eventually.of_forall h⟩
  push Not at h
  obtain ⟨m, hm⟩ := h
  have ho : Key.bit b i ∈ own (s m) := by
    cases he : s m with
    | small => simp [he, read] at hm
    | high c n t =>
      obtain ⟨rfl, rfl⟩ : c = b ∧ t = some i := by simpa [he, read] using hm
      simp [own]
  exact ⟨_, hs m m _ (.inl ho)⟩

private theorem stable_high {s : ℕ → Point} {z : Point} (hs : Stable s z)
    (b : Branch) (n : ℕ) (h : ∀ᶠ m in atTop, ∃ t, s m = high b n t) :
    ∃ x, Tendsto s atTop (𝓝 x) := by
  by_cases hb : ∀ i, ∀ᶠ m in atTop, read (s m) (.bit b i) = .off
  · refine ⟨high b n none, tendsto_read fun k ↦ ?_⟩
    obtain ⟨i, hi⟩ := near_apex b n k
    filter_upwards [h, hb i] with m hm hm'
    obtain ⟨t, ht⟩ := hm
    rw [ht] at hm' ⊢
    exact hi _ (by simpa [read] using hm')
  push Not at hb
  obtain ⟨i, hi⟩ := hb
  obtain ⟨c, hc⟩ := stable_bit hs b i
  obtain ⟨m, hm, hm'⟩ := (hi.and_eventually hc).exists
  have hne : c ≠ .off := hm' ▸ hm
  refine ⟨high b n (some i), tendsto_const_nhds.congr' ?_⟩
  filter_upwards [h, hc] with j hj hj'
  obtain ⟨t, ht⟩ := hj
  have ht' : t = some i := by simpa [ht, read] using hj'.trans_ne hne
  exact (ht.trans (by rw [ht'])).symm

private theorem shared_node {s : ℕ → Point}
    (h : ∀ b, ∀ᶠ m in atTop, read (s m) (.tag b) = .off)
    (v : Node) (hv : ∃ᶠ m in atTop, v ∈ supp (s m)) : ∃ i j, v ∈ common (s i) (s j) := by
  obtain ⟨i, hi⟩ := hv.exists
  cases he : s i with
  | small S hc =>
    rw [he] at hi
    exact ⟨i, i, by rw [he]; exact ⟨hi, hi⟩⟩
  | high b n t =>
    obtain ⟨j, hj, hj'⟩ := (hv.and_eventually (h b)).exists
    refine ⟨i, j, ?_⟩
    rw [he] at hi ⊢
    cases he' : s j with
    | small S hc =>
      rw [he'] at hj
      exact ⟨hi, hj⟩
    | high c m u =>
      rw [he'] at hj hj'
      have hne : b ≠ c := by simpa [read, eq_comm] using hj'
      rw [common, ite_eq_right hne]
      exact ⟨hi, hj⟩

private theorem stable_small {s : ℕ → Point} {z : Point} (hs : Stable s z)
    (h : ∀ b, ∀ᶠ m in atTop, read (s m) (.tag b) = .off) :
    ∃ x, Tendsto s atTop (𝓝 x) := by
  classical
  let S := {v | ∃ᶠ m in atTop, v ∈ supp (s m)}
  have hc : S.Countable := by
    refine (countable_iUnion fun i ↦ countable_iUnion fun j ↦
      common_countable (s i) (s j)).mono ?_
    exact fun v hv ↦ mem_iUnion₂.mpr (shared_node h v hv)
  refine ⟨small S hc, tendsto_read fun k ↦ ?_⟩
  cases k with
  | tag b => exact h b
  | bit b i =>
    filter_upwards [h b] with m hm
    cases he : s m with
    | small => rfl
    | high c n t =>
      have : c ≠ b := by simpa [he, read] using hm
      simp [read, this]
  | tree j =>
    by_cases hj : j ∈ S
    · have hf : ∃ᶠ m in atTop, j ∈ supp (s m) := hj
      obtain ⟨i, k, hik⟩ := shared_node h j hf
      have he := hs i k _ (.inr (mem_image_of_mem Key.tree hik))
      obtain ⟨m, hm, hm'⟩ := (hf.and_eventually he).exists
      refine he.mono fun _ hu ↦ hu.trans (hm'.symm.trans ?_)
      rw [read, read, ite_eq_left hm, ite_eq_left (show j ∈ supp (small S hc) from hj)]
    · have hn : ∀ᶠ m in atTop, j ∉ supp (s m) := not_frequently.mp hj
      refine hn.mono fun _ hm ↦ ?_
      rw [read, read, ite_eq_right hm, ite_eq_right (show j ∉ supp (small S hc) from hj)]

/-- The proximal strategy monitors the tags and the countable intersections
of supports revealed by finite histories. -/
theorem proximal : ProximalSpace Point := by
  classical
  choose T ht hs using fun x y ↦ PointGames.finite_approx (watch_countable x y)
  let W (n : ℕ) (t : Fin n → Point) := ⋃ i, ⋃ j, T (t i) (t j) n
  let D (n : ℕ) (t : Fin n → Point) :=
    ⋂ k ∈ W n t, {p : Point × Point | read p.1 k = read p.2 k}
  have hd (n t) : D n t ∈ uniformity Point := by
    refine (biInter_mem (finite_iUnion fun _ ↦ finite_iUnion fun _ ↦ ht _ _ _)).mpr ?_
    intro k _
    have h : UniformContinuous (fun x ↦ read x k) :=
      (Pi.uniformContinuous_proj (fun _ : Key ↦ Code) k).comp uniformContinuous_comap
    exact h (DiscreteUniformity.relId_mem_uniformity Code)
  refine ⟨inferInstance, rfl, D, hd, fun s _ z hz ↦ ?_⟩
  have h : Stable s z := by
    intro i j k hk
    filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j, hs (s i) (s j) k hk]
      with m hi hj hmk
    exact mem_iInter₂.mp (hz m) k (mem_iUnion₂.mpr ⟨⟨i, hi⟩, ⟨j, hj⟩, hmk⟩)
  by_cases ha : ∀ b, ∀ᶠ m in atTop, read (s m) (.tag b) = .off
  · exact stable_small h ha
  push Not at ha
  obtain ⟨b, hb⟩ := ha
  obtain ⟨n, hn⟩ := (stable_tag h b).resolve_left (not_eventually.mpr hb)
  exact stable_high h b n hn

private def initial (b : Branch) (a : OmegaOne) : Point :=
  small (node b '' Iic a) ((OmegaOne.countable_Iic a).image _)

private def digit (a : OmegaOne) : Key → ℕ
  | .tree j => j.2 a
  | .tag b => b a
  | .bit b _ => b a

private theorem node_eq {b c : Branch} {a : OmegaOne}
    (h : ∀ i < a, b i = c i) {i : OmegaOne} (hi : i ≤ a) :
    node b i = node c i := by
  refine Prod.ext rfl (funext fun j ↦ ?_)
  by_cases hj : j < i
  · simp [node, hj, h j (hj.trans_le hi)]
  simp [node, hj]

private theorem reads_eq {b c : Branch} {a : OmegaOne}
    (h : ∀ i < a, b i = c i) {k : Key} (hk : b a ≠ digit a k) (n : ℕ) :
    read (high b n none) k = read (initial c a) k := by
  cases k with
  | tree j =>
    have hs : j ∈ supp (high b n none) ↔ j ∈ supp (initial c a) := by
      change (j ∈ range (node b) ∧ _) ↔ j ∈ node c '' Iic a
      constructor
      · rintro ⟨⟨i, rfl⟩, _⟩
        have hi : i ≤ a := le_of_not_gt fun ha ↦ hk (by simp [digit, node, ha])
        exact ⟨i, mem_Iic.mpr hi, (node_eq h hi).symm⟩
      rintro ⟨i, hi, rfl⟩
      exact ⟨⟨i, node_eq h (mem_Iic.mp hi)⟩, by simp⟩
    by_cases hj : j ∈ supp (high b n none)
    · rw [read, read, ite_eq_left hj, ite_eq_left (hs.mp hj)]
    rw [read, read, ite_eq_right hj, ite_eq_right (mt hs.mpr hj)]
  | tag d =>
    have : b ≠ d := fun he ↦ hk (congrFun he a)
    simp [read, initial, this]
  | bit d i => simp [read, initial]

private theorem branch (N : Branch → OmegaOne → Set Point)
    (hn : ∀ b a, N b a ∈ 𝓝 (initial b a)) :
    ∃ b : Branch, ∀ a, ∃ c : Branch, node b a = node c a ∧
      ∀ n, high b n none ∈ N c a := by
  classical
  have aux (c : Branch) (a : OmegaOne) :
      ∃ d : ℕ, ∀ b : Branch, (∀ i < a, b i = c i) → b a = d →
        ∀ n, high b n none ∈ N c a := by
    have hu := hn c a
    rw [inducing.nhds_eq_comap, mem_comap] at hu
    obtain ⟨W, hw, hW⟩ := hu
    rw [nhds_pi, mem_pi'] at hw
    obtain ⟨s, V, hv, hs⟩ := hw
    obtain ⟨d, -, hd⟩ := infinite_univ.exists_notMem_finite (s.finite_toSet.image (digit a))
    refine ⟨d, fun b h he n ↦ hW (hs (a := read (high b n none)) ?_)⟩
    intro k hk
    rw [reads_eq h (show b a ≠ digit a k from fun he' ↦ hd ⟨k, hk, he'.symm.trans he⟩)]
    exact mem_of_mem_nhds (hv k)
  choose f hf using aux
  let stem (a : OmegaOne) (r : ∀ i, i < a → ℕ) : Branch :=
    fun i ↦ if hi : i < a then r i hi else 0
  let F (a : OmegaOne) (r : ∀ i, i < a → ℕ) := f (stem a r) a
  let b : Branch := wellFounded_lt.fix F
  refine ⟨b, fun a ↦ ?_⟩
  let c := stem a (fun i _ ↦ b i)
  have h (i) (hi : i < a) : b i = c i := by simp [c, stem, hi]
  exact ⟨c, node_eq h le_rfl, hf c a b h (WellFounded.fix_eq _ _ _)⟩

private theorem uniform_avoidance {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] {e : Point → G} (he : IsEmbedding e) :
    ∃ b : Branch, ∀ a, ∃ W ∈ 𝓝 (1 : G), ∀ n,
      (e (high b n none))⁻¹ * e (high b n (some (label a n))) ∉ W := by
  have aux (c : Branch) (a : OmegaOne) :
      ∃ N ∈ 𝓝 (initial c a), ∃ W ∈ 𝓝 (1 : G), ∀ x ∈ N, ∀ y,
        (e x)⁻¹ * e y ∈ W → node c a ∈ supp y := by
    let p := initial c a
    have hn : {y | node c a ∈ supp y} ∈ 𝓝 p := by
      have h : Continuous (fun x ↦ read x (.tree (node c a))) :=
        (continuous_apply (Key.tree (node c a))).comp inducing.continuous
      have hs : node c a ∈ supp p := ⟨a, mem_Iic.mpr le_rfl, rfl⟩
      have ht : ({Code.on 0} : Set Code) ∈ 𝓝 (read p (.tree (node c a))) := by
        rw [read, ite_eq_left hs]
        exact (isOpen_discrete _).mem_nhds rfl
      exact mem_of_superset (h.continuousAt.preimage_mem_nhds ht)
        (fun x hx ↦ by simpa [read] using hx)
    rw [he.isInducing.nhds_eq_comap, mem_comap] at hn
    obtain ⟨V, hv, hV⟩ := hn
    have hu : {u : Point × G | e u.1 * u.2 ∈ V} ∈ 𝓝 (p, 1) := by
      exact ((he.continuous.comp continuous_fst).mul continuous_snd).continuousAt.preimage_mem_nhds
        (by simpa using hv)
    obtain ⟨N, hN, W, hW, hw⟩ := mem_nhds_prod_iff.mp hu
    refine ⟨N, hN, W, hW, fun x hx y hy ↦ hV ?_⟩
    have := hw (show (x, (e x)⁻¹ * e y) ∈ N ×ˢ W from ⟨hx, hy⟩)
    simpa using this
  choose N hN W hW hw using aux
  obtain ⟨b, hb⟩ := branch N hN
  refine ⟨b, fun a ↦ ?_⟩
  obtain ⟨c, heq, hc⟩ := hb a
  refine ⟨W c a, hW c a, fun n hn ↦ ?_⟩
  have hi := hw c a _ (hc n) _ hn
  rw [← heq] at hi
  exact hi.2 rfl

private theorem bounded_choices (f : (m : ℕ) → (Fin m → ℕ × OmegaOne) → OmegaOne) :
    ∃ M : Set OmegaOne, M.Countable ∧
      ∀ m (u : Fin m → ℕ × M), f m (fun i ↦ ((u i).1, (u i).2.val)) ∈ M := by
  let next (A : Set OmegaOne) := ⋃ m, range fun u : Fin m → ℕ × A ↦
    f m (fun i ↦ ((u i).1, (u i).2.val))
  let A : ℕ → Set OmegaOne := Nat.rec ∅ (fun _ s ↦ s ∪ next s)
  have ha : Monotone A := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hc (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      have := ih.to_subtype
      exact ih.union (countable_iUnion fun _ ↦ countable_range _)
  let M := ⋃ i, A i
  refine ⟨M, countable_iUnion hc, fun m u ↦ ?_⟩
  have h (i : Fin m) : ∃ k, (u i).2.val ∈ A k := mem_iUnion.mp (u i).2.property
  choose k hk using h
  obtain ⟨n, hn⟩ := (finite_range k).bddAbove
  let v : Fin m → ℕ × ↥(A n) := fun i ↦
    ((u i).1, ⟨(u i).2.val, ha (hn (mem_range_self i)) (hk i)⟩)
  exact mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion.mpr ⟨m, v, rfl⟩)⟩

private theorem defeat {G : Type} [TopologicalSpace G] {p : G}
    (D : (m : ℕ) → (Fin m → G) → Set G) (hd : ∀ m t, D m t ∈ 𝓝 p)
    (d : ℕ → OmegaOne → G) (he : ∀ n, Tendsto (d n) cofinite (𝓝 p)) :
    ∃ a s, (∀ m, s m ∈ D m (past s m)) ∧ ∀ m, ∃ n, s m = d n (label a n) := by
  have aux (m : ℕ) (u : Fin m → ℕ × OmegaOne) :
      ∃ i, ∀ n, d n i ∈ D m (fun k ↦ d (u k).1 (u k).2) := by
    let B := D m (fun k ↦ d (u k).1 (u k).2)
    have hc (n : ℕ) : {i | d n i ∉ B}.Countable :=
      (show {i | d n i ∉ B}.Finite from (he n) (hd _ _)).countable
    by_contra! hn
    exact not_countable_univ ((countable_iUnion hc).mono (fun i _ ↦ mem_iUnion.mpr (hn i)))
  choose f hf using aux
  obtain ⟨M, hc, hM⟩ := bounded_choices f
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
  let e (r : ℕ × M) := d r.1 r.2.val
  let V (m : ℕ) (u : Fin m → ℕ × M) :=
    {r : ℕ × M | e r ∈ D m (e ∘ u) ∧ e r = d r.1 (label a r.1)}
  have hv (m u) : (V m u).Nonempty := by
    let v (i : Fin m) := ((u i).1, (u i).2.val)
    have hi := hM m u
    obtain ⟨n, hn⟩ := (enums a).choose_spec (mem_Iic.mpr (ha hi))
    exact ⟨(n, ⟨f m v, hi⟩), hf m v n, congrArg (d n) hn.symm⟩
  obtain ⟨s, hs⟩ := WSpace.play V hv
  exact ⟨a, e ∘ s, fun m ↦ (hs m).1, fun m ↦ ⟨(s m).1, (hs m).2⟩⟩

/-- A single branch supplies a play of differences which stays outside one
identity neighbourhood in every proposed ambient topological W-group. -/
theorem not_embeds : ¬EmbedsInWGroup Point := by
  rintro ⟨G, t, hg, hw, e, he⟩
  obtain ⟨g, htg⟩ := hg.out
  let : Group G := g
  have : IsTopologicalGroup G := htg
  obtain ⟨b, hb⟩ := uniform_avoidance he
  obtain ⟨D, hd, hwin⟩ := hw.out 1
  let d (n : ℕ) (i : OmegaOne) :=
    (e (high b n none))⁻¹ * e (high b n (some i))
  have ht (n) : Tendsto (d n) cofinite (𝓝 1) := by
    have h := (he.continuous.tendsto _).comp (apex b n)
    simpa only [inv_mul_cancel, d, comp_apply] using
      (tendsto_const_nhds (x := (e (high b n none))⁻¹)).mul h
  obtain ⟨a, s, hs, hp⟩ := defeat D hd d ht
  obtain ⟨W, hW, ha⟩ := hb a
  obtain ⟨m, hm⟩ := ((hwin s hs).eventually hW).exists
  obtain ⟨n, hn⟩ := hp m
  rw [hn] at hm
  exact ha n hm

end TopologyByExample.ProximalTree
