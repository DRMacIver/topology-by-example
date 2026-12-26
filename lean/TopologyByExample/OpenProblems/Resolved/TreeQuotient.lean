/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.FreeTree
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Data.Set.Finite.List

/-!
# A quotient compact image of a metric space that is not a countable-to-one quotient image

There is a quotient map with compact fibres of a metric space onto a space `X` such that every
quotient map of a metric space onto `X` has an uncountable fibre. This answers negatively Question
4.4 of S. Lin and J. Zhang, *Some questions on point-countable covers and sequence-covering
mappings*.

The space `X` consists of isolated points, the finite sequences in `T × W`, where `T` is a set with
`2 ^ |T| ≤ |T| ^ ℵ₀` and `W` has cardinality `ℵ₂`, and of points `ξ`. A point `ξ` is obtained by
collapsing a Cantor set of infinite sequences that are the branches of a binary tree. The points
`ξ` enumerate the candidates for the trace of a point-countable base on the set of finite sequences,
and the tree for `ξ` is free with respect to the candidate.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TreeQuotient

open SpmAndArxivSurveys

/-! ### The points -/

/-- The points of the metric space: finite sequences and pairs of an index and a branch. -/
private inductive Dom (A Ξ : Type) : Type
  | node (l : List A)
  | lim (ξ : Ξ) (b : ℕ → Bool)

/-- The points of the quotient. -/
private inductive Cod (A Ξ : Type) : Type
  | node (l : List A)
  | pt (ξ : Ξ)

variable {A Ξ : Type}

/-- The quotient map. -/
private def proj : Dom A Ξ → Cod A Ξ
  | .node l => .node l
  | .lim ξ _ => .pt ξ

/-- The initial segment of length `n`. -/
private def pre {B : Type} (z : ℕ → B) (n : ℕ) : List B := (List.range n).map z

private theorem length_pre {B : Type} (z : ℕ → B) (n : ℕ) : (pre z n).length = n := by simp [pre]

private theorem pre_prefix {B : Type} (z : ℕ → B) {m n : ℕ} (h : m ≤ n) : pre z m <+: pre z n := by
  rw [List.prefix_iff_eq_take, length_pre, pre, pre, ← List.map_take, List.take_range,
    min_eq_left h]

private theorem getElem?_pre {B : Type} (z : ℕ → B) {i n : ℕ} (h : i < n) :
    (pre z n)[i]? = some (z i) := by simp [pre, h]

variable (s : Ξ → (ℕ → Bool) → ℕ → A)

/-- The sequence of a point of the metric space. -/
private def seq : Dom A Ξ → ℕ → Option A
  | .node l, i => l[i]?
  | .lim ξ b, i => some (s ξ b i)

/-! ### The argument for quotient maps onto the space -/

/-- The properties of the topologies that are used. -/
private structure IsGood [TopologicalSpace (Dom A Ξ)] [TopologicalSpace (Cod A Ξ)] : Prop where
  isOpen_node (l : List A) : IsOpen ({.node l} : Set (Dom A Ξ))
  isOpen_seq (m : ℕ) (a : ℕ → A) : IsOpen {p | ∀ i ≤ m, seq s p i = some (a i)}
  tendsto (ξ : Ξ) (b : ℕ → Bool) :
    Tendsto (fun k ↦ Dom.node (pre (s ξ b) k)) atTop (𝓝 (.lim ξ b))
  isCompact (ξ : Ξ) : IsCompact (range (Dom.lim ξ) : Set (Dom A Ξ))
  isQuotientMap : IsQuotientMap (proj : Dom A Ξ → Cod A Ξ)

section Argument

variable {s} [TopologicalSpace (Dom A Ξ)] [TopologicalSpace (Cod A Ξ)] (hs : IsGood s)

include hs

private theorem isClosed_of_preimage {R : Set (Cod A Ξ)} {S : Set (Dom A Ξ)} (hS : IsClosed S)
    (h : ∀ p, proj p ∈ R ↔ p ∈ S) : IsClosed R := by
  rw [← hs.isQuotientMap.isClosed_preimage]
  have h1 : proj ⁻¹' R = S := by
    ext p
    exact h p
  rwa [h1]

private theorem not_tendsto [T2Space (Dom A Ξ)] [FrechetUrysohnSpace (Dom A Ξ)]
    {G : Set (Dom A Ξ)} (hG : IsOpen G) {ξ : Ξ} (hGξ : ∀ b, .lim ξ b ∈ G) {y : ℕ → List A}
    (hy : ∀ n, .node (y n) ∉ G) :
    ¬ Tendsto (fun n ↦ (.node (y n) : Cod A Ξ)) atTop (𝓝 (.pt ξ)) := by
  intro hlim
  let S : Set (Dom A Ξ) := range fun n ↦ .node (y n)
  by_cases hcl : IsClosed S
  · have h1 : IsClosed (range fun n ↦ (.node (y n) : Cod A Ξ)) := by
      refine isClosed_of_preimage hs hcl fun p ↦ ?_
      rcases p with l | ⟨η, b⟩
      · constructor
        · rintro ⟨n, hn⟩
          cases hn
          exact ⟨n, rfl⟩
        · rintro ⟨n, hn⟩
          cases hn
          exact ⟨n, rfl⟩
      · constructor
        · rintro ⟨n, hn⟩
          cases hn
        · rintro ⟨n, hn⟩
          cases hn
    obtain ⟨n, hn⟩ := h1.mem_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self n)
    cases hn
  obtain ⟨p, hp, hpS⟩ : ∃ p ∈ closure S, p ∉ S := by
    by_contra! h
    exact hcl (isClosed_of_closure_subset h)
  rcases p with l | ⟨η, b⟩
  · obtain ⟨q, hq, hqS⟩ := mem_closure_iff.mp hp _ (hs.isOpen_node l) rfl
    cases (show q = .node l from hq)
    exact hpS hqS
  have hne : η ≠ ξ := by
    rintro rfl
    obtain ⟨_, hq, n, rfl⟩ := mem_closure_iff.mp hp _ hG (hGξ b)
    exact hy n hq
  obtain ⟨u, huS, hu⟩ := mem_closure_iff_seq_limit.mp hp
  have h1 : IsClosed (insert (.pt η) {q | ∃ k n, u k = .node (y n) ∧ q = .node (y n)} :
      Set (Cod A Ξ)) := by
    refine isClosed_of_preimage hs
      (hu.isCompact_insert_range.union (hs.isCompact η)).isClosed fun p ↦ ?_
    rcases p with l | ⟨ζ, d⟩
    · constructor
      · rintro (h | ⟨k, n, hk, h⟩)
        · cases h
        · cases h
          exact .inl (.inr ⟨k, hk⟩)
      · rintro ((h | ⟨k, hk⟩) | ⟨d, h⟩)
        · cases h
        · obtain ⟨n, hn⟩ := huS k
          have h2 : (.node (y n) : Dom A Ξ) = .node l := hn.trans hk
          cases h2
          exact .inr ⟨k, n, hk, rfl⟩
        · cases h
    · constructor
      · rintro (h | ⟨k, n, hk, h⟩)
        · cases h
          exact .inr ⟨d, rfl⟩
        · cases h
      · rintro ((h | ⟨k, hk⟩) | ⟨d, h⟩)
        · cases h
          exact .inl rfl
        · obtain ⟨n, hn⟩ := huS k
          cases (show (.node (y n) : Dom A Ξ) = .lim ζ d from hn.trans hk)
        · cases h
          exact .inl rfl
  have h2 : (.pt ξ : Cod A Ξ) ∉
      (insert (.pt η) {q | ∃ k n, u k = .node (y n) ∧ q = .node (y n)} : Set (Cod A Ξ)) := by
    rintro (h | ⟨k, n, -, h⟩)
    · cases h
      exact hne rfl
    · cases h
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually (h1.isOpen_compl.mem_nhds h2))
  have h3 : IsClosed ((fun n ↦ (.node (y n) : Dom A Ξ)) '' Iio N) :=
    ((finite_Iio N).image _).isClosed
  obtain ⟨n, -, hn⟩ := h3.mem_of_tendsto hu (Eventually.of_forall fun k ↦ by
    obtain ⟨n, hn⟩ := huS k
    exact ⟨n, not_le.mp fun h ↦ hN n h (.inr ⟨k, n, hn.symm, rfl⟩), hn⟩)
  cases hn

variable {N : Type} [TopologicalSpace N] {g : N → Cod A Ξ}

/-- A point of the fibre that belongs to a given branch. -/
private theorem exists_mem_fibre [T2Space (Dom A Ξ)] (hg : IsQuotientMap g) (ξ : Ξ)
    (b : ℕ → Bool) : ∃ z, g z = .pt ξ ∧
      ∀ V ∈ 𝓝 z, ∀ m, ∃ k ≥ m, ∃ w ∈ V, g w = .node (pre (s ξ b) k) := by
  let S : Set (Cod A Ξ) := range fun k ↦ .node (pre (s ξ b) k)
  have hS : ¬ IsClosed (g ⁻¹' S) := by
    rw [hg.isClosed_preimage, ← hs.isQuotientMap.isClosed_preimage]
    intro h
    obtain ⟨k, hk⟩ := h.mem_of_tendsto (hs.tendsto ξ b) (Eventually.of_forall fun k ↦ ⟨k, rfl⟩)
    cases hk
  have hS' : IsClosed (insert (.pt ξ) S) := by
    refine isClosed_of_preimage hs ((hs.tendsto ξ b).isCompact_insert_range.union
      (hs.isCompact ξ)).isClosed fun p ↦ ?_
    rcases p with l | ⟨ζ, d⟩
    · constructor
      · rintro (h | ⟨k, h⟩)
        · cases h
        · cases h
          exact .inl (.inr ⟨k, rfl⟩)
      · rintro ((h | ⟨k, h⟩) | ⟨d, h⟩)
        · cases h
        · cases h
          exact .inr ⟨k, rfl⟩
        · cases h
    · constructor
      · rintro (h | ⟨k, h⟩)
        · cases h
          exact .inr ⟨d, rfl⟩
        · cases h
      · rintro ((h | ⟨k, h⟩) | ⟨d, h⟩)
        · cases h
          exact .inl rfl
        · cases h
        · cases h
          exact .inl rfl
  obtain ⟨z, hz, hzS⟩ : ∃ z ∈ closure (g ⁻¹' S), z ∉ g ⁻¹' S := by
    by_contra! h
    exact hS (isClosed_of_closure_subset h)
  have hzξ : g z = .pt ξ := (closure_minimal (preimage_mono (subset_insert _ _))
    (hS'.preimage hg.continuous) hz).resolve_right hzS
  refine ⟨z, hzξ, fun V hV m ↦ ?_⟩
  have hE : IsClosed (⋃ k ∈ Iio m, ({.node (pre (s ξ b) k)} : Set (Cod A Ξ))) := by
    refine (finite_Iio m).isClosed_biUnion fun k _ ↦ ?_
    refine isClosed_of_preimage hs (isClosed_singleton (x := .node (pre (s ξ b) k))) fun p ↦ ?_
    rcases p with l | ⟨ζ, d⟩
    · constructor
      · intro h
        cases h
        rfl
      · intro h
        cases h
        rfl
    · constructor
      · intro h
        cases h
      · intro h
        cases h
  obtain ⟨w, ⟨hwV, hwE⟩, k, hk⟩ := mem_closure_iff_nhds.mp hz _
    (inter_mem hV ((hE.preimage hg.continuous).isOpen_compl.mem_nhds fun h ↦ by
      obtain ⟨k, -, h⟩ := mem_iUnion₂.mp h
      cases hzξ.symm.trans h))
  refine ⟨k, not_lt.mp fun hlt ↦ hwE (mem_iUnion₂.mpr ⟨k, hlt, hk.symm⟩), w, hwV, hk.symm⟩

end Argument

/-! ### The topology -/

private theorem exists_topology {s : Ξ → (ℕ → Bool) → ℕ → A}
    (hloc : ∀ ξ b b' i, pre b i = pre b' i → s ξ b i = s ξ b' i)
    (hinj : ∀ ξ b ξ' b', s ξ b = s ξ' b' → ξ = ξ' ∧ b = b') :
    ∃ (_ : MetricSpace (Dom A Ξ)) (_ : TopologicalSpace (Cod A Ξ)), IsGood s := by
  let : TopologicalSpace (Option A) := ⊥
  have : DiscreteTopology (Option A) := ⟨rfl⟩
  have hseq : Injective (seq s) := by
    intro p q h
    have hcross (l : List A) (ξ : Ξ) (b : ℕ → Bool) : seq s (.node l) ≠ seq s (.lim ξ b) := by
      intro h
      have h1 : l[l.length]? = some _ := congrFun h l.length
      simp at h1
    rcases p with l | ⟨ξ, b⟩ <;> rcases q with l' | ⟨ξ', b'⟩
    · exact congrArg _ (List.ext_getElem? fun i ↦ congrFun h i)
    · exact absurd h (hcross _ _ _)
    · exact absurd h.symm (hcross _ _ _)
    · obtain ⟨rfl, rfl⟩ := hinj ξ b ξ' b' (funext fun i ↦ Option.some_injective _ (congrFun h i))
      rfl
  let t : TopologicalSpace (Dom A Ξ) := .induced (seq s) inferInstance
  have hemb : IsEmbedding (seq s : Dom A Ξ → ℕ → Option A) := ⟨⟨rfl⟩, hseq⟩
  have : MetrizableSpace (Dom A Ξ) := hemb.metrizableSpace
  have hcyl (m : ℕ) (a : ℕ → Option A) : IsOpen {p : Dom A Ξ | ∀ i ≤ m, seq s p i = a i} := by
    have h1 : {p : Dom A Ξ | ∀ i ≤ m, seq s p i = a i} =
        ⋂ i ∈ Iic m, (fun p ↦ seq s p i) ⁻¹' {a i} := by
      ext p
      simp
    rw [h1]
    exact (finite_Iic m).isOpen_biInter fun i _ ↦
      (isOpen_discrete _).preimage ((continuous_apply i).comp hemb.continuous)
  let t' : TopologicalSpace (Cod A Ξ) := .coinduced proj t
  suffices h : IsGood s from ⟨metrizableSpaceMetric (Dom A Ξ), t', h⟩
  refine ⟨fun l ↦ ?_, fun m a ↦ hcyl m _, fun ξ b ↦ ?_, fun ξ ↦ ?_, ⟨⟨rfl⟩, fun q ↦ ?_⟩⟩
  · convert hcyl l.length (seq s (.node l)) using 1
    ext p
    constructor
    · rintro rfl i -
      rfl
    · intro h
      rcases p with l' | ⟨ξ, b⟩
      · have h1 : l'[l.length]? = none := (h l.length le_rfl).trans (by simp [seq])
        have h2 : l'.length ≤ l.length := List.getElem?_eq_none_iff.mp h1
        refine congrArg Dom.node (List.ext_getElem? fun i ↦ ?_)
        rcases le_or_gt i l.length with hi | hi
        · exact h i hi
        · rw [List.getElem?_eq_none_iff.mpr hi.le, List.getElem?_eq_none_iff.mpr (h2.trans hi.le)]
      · have h1 : some (s ξ b l.length) = l[l.length]? := h l.length le_rfl
        simp at h1
  · rw [hemb.tendsto_nhds_iff, tendsto_pi_nhds]
    intro i
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with k hk
    exact (getElem?_pre _ hk).symm
  · refine isCompact_range (hemb.continuous_iff.mpr (continuous_pi fun i ↦
      continuous_iff_continuousAt.mpr fun b ↦ ?_))
    have h1 : ∀ᶠ d in 𝓝 b, ∀ j ∈ Iio i, d j = b j :=
      (eventually_all_finite (finite_Iio i)).mpr fun j _ ↦
        ((continuous_apply j).tendsto b).eventually (IsOpen.mem_nhds (isOpen_discrete {b j}) rfl)
    refine (continuousAt_const (y := some (s ξ b i))).congr ?_
    filter_upwards [h1] with d hd
    refine congrArg some (hloc ξ b d i ?_)
    exact List.map_congr_left fun j hj ↦ (hd j (List.mem_range.mp hj)).symm
  · rcases q with l | ξ
    · exact ⟨.node l, rfl⟩
    · exact ⟨.lim ξ fun _ ↦ false, rfl⟩

/-! ### The choice of the trees -/

section Trees

variable {T W : Type}

/-- The second coordinates of the `m`-th terms of the finite sequences `l` with `α ∈ q l`. -/
private def terms (q : List (T × W) → Set T) (m : ℕ) (α : T) : Set W :=
  {w | ∃ l, α ∈ q l ∧ ∃ a, l[m]? = some a ∧ a.2 = w}

/-- The set of points that the tree for `q` has to avoid. -/
private def avoid (c : ℕ → T) (q : List (T × W) → Set T) (u : Set W) : Set W :=
  u ∪ ⋃ l ∈ {l : List (T × W) | ∀ a ∈ l, a ∈ range c ×ˢ u}, ⋃ α ∈ q l, ⋃ m,
    {w ∈ terms q m α | (terms q m α).Finite}

private theorem avoid_mono (c : ℕ → T) (q : List (T × W) → Set T) : Monotone (avoid c q) := by
  rintro u v huv w (hw | hw)
  · exact .inl (huv hw)
  · obtain ⟨l, hl, hw⟩ := mem_iUnion₂.mp hw
    exact .inr (mem_iUnion₂.mpr ⟨l, fun a ha ↦ ⟨(hl a ha).1, huv (hl a ha).2⟩, hw⟩)

private theorem countable_lists {B : Type} {S : Set B} (hS : S.Countable) :
    {l : List B | ∀ a ∈ l, a ∈ S}.Countable := by
  have := hS.to_subtype
  refine (countable_range fun l : List S ↦ l.map Subtype.val).mono fun l hl ↦ ?_
  exact ⟨l.attach.map fun a ↦ ⟨a.val, hl a.val a.property⟩, by simp⟩

private theorem countable_avoid (c : ℕ → T) {q : List (T × W) → Set T}
    (hq : ∀ l, (q l).Countable) (u : Set W) (hu : u.Countable) : (avoid c q u).Countable := by
  refine hu.union ((countable_lists ((countable_range c).prod hu)).biUnion fun l _ ↦
    (hq l).biUnion fun α _ ↦ countable_iUnion fun m ↦ ?_)
  by_cases h : (terms q m α).Finite
  · exact h.countable.mono fun w hw ↦ hw.1
  · exact countable_empty.mono fun w hw ↦ h hw.2

private theorem exists_tree (hW : ℵ₁ < #W) (c : ℕ → T) (q : List (T × W) → Set T) :
    ∃ x : List Bool → W, (∀ ρ σ : List Bool, ρ.length ≤ σ.length → ¬ ρ <+: σ →
        x ρ ∉ x '' {τ | τ <+: σ}) ∧ ((∀ l, (q l).Countable) →
      ∀ ρ σ : List Bool, ρ.length ≤ σ.length → ¬ ρ <+: σ →
        x ρ ∉ avoid c q (x '' {τ | τ <+: σ})) := by
  by_cases hq : ∀ l, (q l).Countable
  · obtain ⟨x, hx⟩ := FreeTree.exists_free_tree hW (avoid_mono c q) (countable_avoid c hq)
    exact ⟨x, fun ρ σ h h' h'' ↦ hx ρ σ h h' (.inl h''), fun _ ↦ hx⟩
  · obtain ⟨x, hx⟩ := FreeTree.exists_free_tree hW monotone_id fun u hu ↦ hu
    exact ⟨x, hx, fun h ↦ absurd h hq⟩

end Trees

/-- A set `T` with `2 ^ |T| ≤ |T| ^ ℵ₀`, and a set `W` of cardinality greater than `ℵ₁`. -/
private theorem exists_sets : ∃ W T : Type, ℵ₁ < #W ∧ #W ≤ #T ∧ ℵ₀ ≤ #T ∧
    ∃ f : Set T → ℕ → T, Injective f := by
  let K : ℕ → Type := fun n ↦ Nat.rec (ℵ_ 2 : Cardinal.{0}).out (fun _ B ↦ Set B) n
  have hWT : #(ℵ_ 2 : Cardinal.{0}).out ≤ #(Σ n, K n) :=
    mk_le_of_injective (f := fun w ↦ (⟨0, w⟩ : Σ n, K n)) fun v w h ↦ by
      cases h
      rfl
  have hW : ℵ₁ < #(ℵ_ 2 : Cardinal.{0}).out := by
    rw [mk_out]
    exact aleph_lt_aleph.mpr one_lt_two
  refine ⟨(ℵ_ 2 : Cardinal.{0}).out, Σ n, K n, hW, hWT,
    (aleph0_lt_aleph_one.le.trans hW.le).trans hWT,
    fun S n ↦ ⟨n + 1, ({a : K n | ⟨n, a⟩ ∈ S} : Set (K n))⟩, fun S S' h ↦ ?_⟩
  ext ⟨n, a⟩
  have h1 := congrFun h n
  have h2 : ({a : K n | ⟨n, a⟩ ∈ S} : Set (K n)) = {a : K n | ⟨n, a⟩ ∈ S'} :=
    eq_of_heq (Sigma.mk.inj h1).2
  exact Set.ext_iff.mp h2 a

/-! ### The uncountable fibre -/

section Final

variable {T W : Type} {c : (List (T × W) → Set T) → ℕ → T}
  {x : (List (T × W) → Set T) → List Bool → W}

/-- A family of open sets of a metric space, point-finite for each `n`, that contains arbitrarily
small neighbourhoods of each point. -/
private theorem exists_cover (N : Type) [MetricSpace N] : ∃ V : ℕ × N → Set N,
    (∀ j, IsOpen (V j)) ∧ (∀ w, {j | w ∈ V j}.Countable) ∧
    ∀ z, ∃ i : ℕ → N, ∀ n, z ∈ V (n, i n) ∧ ∀ w ∈ V (n, i n), dist w z < 2 / (n + 1) := by
  have h (n : ℕ) := precise_refinement (fun i : N ↦ Metric.ball i (1 / ((n : ℝ) + 1)))
    (fun _ ↦ Metric.isOpen_ball)
    (eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨i, Metric.mem_ball_self (by positivity)⟩)
  choose v hv hvc hvl hvs using h
  refine ⟨fun j ↦ v j.1 j.2, fun j ↦ hv _ _, fun w ↦ ?_, fun z ↦ ?_⟩
  · refine (countable_iUnion fun n ↦
      (((hvl n).point_finite w).image fun i ↦ (n, i)).countable).mono ?_
    rintro ⟨n, i⟩ hw
    exact mem_iUnion.mpr ⟨n, i, hw, rfl⟩
  · have h1 (n : ℕ) : ∃ i, z ∈ v n i := mem_iUnion.mp (hvc n ▸ mem_univ z)
    choose i hi using h1
    refine ⟨i, fun n ↦ ⟨hi n, fun w hw ↦ ?_⟩⟩
    have h2 : dist w (i n) < 1 / ((n : ℝ) + 1) := hvs n _ hw
    have h3 : dist z (i n) < 1 / ((n : ℝ) + 1) := hvs n _ (hi n)
    calc dist w z ≤ dist w (i n) + dist z (i n) := dist_triangle_right _ _ _
      _ < 1 / ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1) := add_lt_add h2 h3
      _ = 2 / (n + 1) := by ring

/-- The candidate for the trace of the family on the finite sequences. -/
private theorem exists_trace (hT : ℵ₀ ≤ #T) (hWT : #W ≤ #T) {N : Type} {J : Type}
    (g : N → Cod (T × W) (List (T × W) → Set T)) (hg : ∀ q, (g ⁻¹' {q}).Countable)
    (V : J → Set N) (hV : ∀ w, {j | w ∈ V j}.Countable) :
    ∃ q : List (T × W) → Set T, (∀ l, (q l).Countable) ∧
      ∀ j w l, w ∈ V j → g w = .node l → ∃ α, ∀ l', α ∈ q l' ↔ ∃ w' ∈ V j, g w' = .node l' := by
  classical
  let J' (l : List (T × W)) : Set J := {j | ∃ w ∈ V j, g w = .node l}
  have hJ (l : List (T × W)) : (J' l).Countable :=
    ((hg (.node l)).biUnion fun w _ ↦ hV w).mono fun j ⟨w, hw, hwl⟩ ↦
      mem_iUnion₂.mpr ⟨w, hwl, hw⟩
  have hTne : Nonempty T := mk_ne_zero_iff.mp (aleph0_pos.trans_le hT).ne'
  have hle : #(⋃ l, J' l : Set J) ≤ #T := by
    have h1 : #(List (T × W)) ≤ #T := by
      refine (mk_list_le_max _).trans (max_le hT ?_)
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' le_rfl hWT).trans (mul_eq_self hT).le
    have h2 : ⨆ l, #(J' l) ≤ ℵ₀ := ciSup_le' fun l ↦ (hJ l).le_aleph0
    exact (mk_iUnion_le _).trans ((mul_le_mul' h1 h2).trans (mul_eq_left hT hT aleph0_ne_zero).le)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  let e' (j : J) : T := if h : j ∈ ⋃ l, J' l then e ⟨j, h⟩ else Classical.arbitrary T
  have he' {j k : J} (hj : j ∈ ⋃ l, J' l) (hk : k ∈ ⋃ l, J' l) (h : e' j = e' k) : j = k := by
    simp only [e', hj, hk, dite_true] at h
    exact congrArg Subtype.val (e.injective h)
  refine ⟨fun l ↦ e' '' J' l, fun l ↦ (hJ l).image _, fun j w l hw hwl ↦ ⟨e' j, fun l' ↦ ?_⟩⟩
  constructor
  · rintro ⟨k, hk, hkj⟩
    rw [← he' (mem_iUnion.mpr ⟨l', hk⟩) (mem_iUnion.mpr ⟨l, w, hw, hwl⟩) hkj]
    exact hk
  · exact fun h ↦ ⟨j, h, rfl⟩

private theorem exists_uncountable_fibre (hT : ℵ₀ ≤ #T) (hWT : #W ≤ #T)
    [MetricSpace (Dom (T × W) (List (T × W) → Set T))]
    [TopologicalSpace (Cod (T × W) (List (T × W) → Set T))]
    (hs : IsGood fun q b i ↦ (c q i, x q (pre b i)))
    (hx : ∀ q : List (T × W) → Set T, (∀ l, (q l).Countable) →
      ∀ ρ σ : List Bool, ρ.length ≤ σ.length → ¬ ρ <+: σ →
        x q ρ ∉ avoid (c q) q (x q '' {τ | τ <+: σ}))
    {N : Type} [MetricSpace N] {g : N → Cod (T × W) (List (T × W) → Set T)}
    (hg : IsQuotientMap g) : ¬ ∀ p, (g ⁻¹' {p}).Countable := by
  intro hgc
  obtain ⟨V, hV, hVc, hVn⟩ := exists_cover N
  obtain ⟨q, hq, hqV⟩ := exists_trace hT hWT g hgc V hVc
  choose z hz hzb using exists_mem_fibre hs hg q
  have : Uncountable (ℕ → Bool) := aleph0_lt_mk_iff.mp (by simp [aleph0_lt_continuum])
  suffices hinj : Injective z by
    refine not_countable_univ (α := ℕ → Bool) (countable_of_injective_of_countable_image
      hinj.injOn ((hgc (.pt q)).mono ?_))
    rintro _ ⟨b, -, rfl⟩
    exact hz b
  intro b b' hbb
  by_contra hne
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  let m := i + 1
  have hm : pre b m ≠ pre b' m := fun h ↦ by
    have h1 : (pre b m)[i]? = (pre b' m)[i]? := by rw [h]
    rw [getElem?_pre _ i.lt_succ_self, getElem?_pre _ i.lt_succ_self] at h1
    exact hi (Option.some_injective _ h1)
  let G : Set (Dom (T × W) (List (T × W) → Set T)) :=
    ⋃ d : ℕ → Bool, {p | ∀ i ≤ m, seq (fun q b i ↦ (c q i, x q (pre b i))) p i =
      some (c q i, x q (pre d i))}
  have hG : IsOpen G := isOpen_iUnion fun d ↦ hs.isOpen_seq m fun i ↦ (c q i, x q (pre d i))
  -- a member of the cover whose finite sequences are close to the branches
  obtain ⟨i, hi⟩ := hVn (z b)
  obtain ⟨n, hn⟩ : ∃ n, ∀ w ∈ V (n, i n), ∀ l, g w = .node l → .node l ∈ G := by
    by_contra! hcon
    choose w hw l hl hlG using hcon
    have h1 : Tendsto w atTop (𝓝 (z b)) := by
      rw [tendsto_iff_dist_tendsto_zero]
      refine squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ ((hi n).2 _ (hw n)).le) ?_
      have h2 := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
      simpa [div_eq_mul_inv] using h2
    refine not_tendsto hs hG (fun d ↦ mem_iUnion.mpr ⟨d, fun i _ ↦ rfl⟩) hlG (ξ := q) ?_
    have h2 := (hg.continuous.tendsto _).comp h1
    rw [hz] at h2
    exact h2.congr fun n ↦ hl n
  have hnhds : V (n, i n) ∈ 𝓝 (z b) := (hV _).mem_nhds (hi n).1
  obtain ⟨k, hk, w, hw, hwk⟩ := hzb b _ hnhds m
  obtain ⟨k', hk', w', hw', hwk'⟩ := hzb b' _ (hbb ▸ hnhds) (m + 1)
  obtain ⟨α, hα⟩ := hqV _ w _ hw hwk
  have hfin : (terms q m α).Finite := by
    refine ((List.finite_length_eq Bool m).image (x q)).subset ?_
    rintro _ ⟨l, hl, a, ha, rfl⟩
    obtain ⟨v, hv, hvl⟩ := (hα l).mp hl
    obtain ⟨d, hd⟩ := mem_iUnion.mp (hn v hv l hvl)
    have h1 : some a = some _ := ha.symm.trans (hd m le_rfl)
    refine ⟨pre d m, length_pre d m, ?_⟩
    rw [Option.some_injective _ h1]
  refine hx q hq (pre b' m) (pre b k) (by rwa [length_pre, length_pre]) (fun h ↦ hm ?_)
    (.inr (mem_iUnion₂.mpr ⟨_, ?_, mem_iUnion₂.mpr ⟨α, (hα _).mpr ⟨w, hw, hwk⟩,
      mem_iUnion.mpr ⟨m, ⟨_, (hα _).mpr ⟨w', hw', hwk'⟩, _, getElem?_pre _ hk', rfl⟩, hfin⟩⟩⟩))
  · refine (List.IsPrefix.eq_of_length (List.prefix_of_prefix_length_le h (pre_prefix b hk) ?_)
      ?_).symm <;> simp [length_pre]
  · intro a ha
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp ha
    exact ⟨mem_range_self j, mem_image_of_mem _ (pre_prefix b (List.mem_range.mp hj).le)⟩

end Final

/-- A quotient compact image of a metric space need not be a countable-to-one quotient image of a
metric space (catalogue problem TBE-OP-3862). -/
public theorem op3862 : ¬ LinZhangQuotientCompactImageIsCountableToOneQuotientImage := by
  intro H
  obtain ⟨W, T, hW, hWT, hT, f, hf⟩ := exists_sets
  -- the first coordinates determine the index
  obtain ⟨c, hc⟩ : ∃ c : (List (T × W) → Set T) → ℕ → T, Injective c := by
    have hle : #(List (T × W) × T) ≤ #T := by
      rw [mk_prod, lift_id, lift_id]
      refine (mul_le_mul' ((mk_list_le_max _).trans (max_le hT ?_)) le_rfl).trans
        (mul_eq_self hT).le
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' le_rfl hWT).trans (mul_eq_self hT).le
    obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
    refine ⟨fun q ↦ f (e '' {p | p.2 ∈ q p.1}), fun q q' h ↦ funext fun l ↦ ?_⟩
    have h1 := image_injective.mpr e.injective (hf h)
    ext α
    exact Set.ext_iff.mp h1 (l, α)
  choose x hx hxa using fun q ↦ exists_tree hW (c q) q
  obtain ⟨_, _, hs⟩ := exists_topology (s := fun q b i ↦ (c q i, x q (pre b i)))
    (fun q b b' i h ↦ by simp only [h]) (by
      intro q b q' b' h
      have h1 : q = q' := hc (funext fun i ↦ congrArg Prod.fst (congrFun h i))
      subst h1
      refine ⟨rfl, funext fun i ↦ by_contra fun hi ↦ ?_⟩
      refine hx q (pre b (i + 1)) (pre b' (i + 1)) (by simp [length_pre]) (fun h2 ↦ hi ?_)
        ⟨_, List.prefix_rfl, (congrArg Prod.snd (congrFun h (i + 1))).symm⟩
      have h3 : (pre b (i + 1))[i]? = (pre b' (i + 1))[i]? := by
        rw [h2.eq_of_length (by simp [length_pre])]
      rw [getElem?_pre _ i.lt_succ_self, getElem?_pre _ i.lt_succ_self] at h3
      exact Option.some_injective _ h3)
  obtain ⟨N, _, g, hg, hgc⟩ := H (Cod (T × W) (List (T × W) → Set T))
    ⟨_, inferInstance, proj, hs.isQuotientMap, fun p ↦ by
      rcases p with l | q
      · refine Set.Finite.isCompact ((finite_singleton (Dom.node l)).subset ?_)
        rintro (l' | ⟨q, b⟩) h
        · cases h
          rfl
        · cases h
      · convert hs.isCompact q using 1
        ext p
        rcases p with l | ⟨q', b⟩
        · constructor
          · intro h
            cases h
          · rintro ⟨b, h⟩
            cases h
        · constructor
          · intro h
            cases h
            exact ⟨b, rfl⟩
          · rintro ⟨b, h⟩
            cases h
            rfl⟩
  exact exists_uncountable_fibre hT hWT hs hxa hg hgc

end TopologyByExample.OpenProblems.Resolved.TreeQuotient
