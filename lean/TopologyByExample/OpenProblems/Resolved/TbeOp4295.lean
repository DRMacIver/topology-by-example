/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.DiamondScatteredConstruction

/-!
# TBE-OP-4295: a feebly compact RC-perfect space which is not normal, under diamond

`proved` derives the catalogue statement from Jensen's diamond principle, and `consistent`
records the library's certificate that diamond is consistent with ZFC. This is the positive
consistency side only; nothing is claimed about ZFC alone.

The existence of such a space under diamond is due to J. R. Porter and R. G. Woods,
*Feebly compact spaces, Martin's axiom, and "diamond"*, Topology Proceedings 9 (1984),
Theorem 4.2. Their space is an Ostaszewski-type topology on `ω₁`, and the construction here
follows the same idea, organised differently.

The points are arranged in countable layers indexed by `ω₁`. Each point of a layer is given a
sequence of earlier compact open neighbourhoods which is locally finite among the earlier points,
and its basic neighbourhoods are the point together with a tail of this sequence. The sequences are
chosen to accumulate every earlier diamond guess, and the whole of the bottom layer, whenever this
set is not yet covered by a compact set. None of the chosen neighbourhoods meets the second layer,
which therefore stays closed and discrete. The space is locally compact and Hausdorff, every
infinite set of the isolated points of the bottom layer has a limit point, and every uncountable set
avoiding the second layer is dense in a tail. This gives feeble compactness, failure of normality,
and that every open set is countable or has a countable complement, from which the space is
RC-perfect.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Order Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4295

open TopologyByExample TopologyByExample.OrdinalCombinatorics
  TopologyByExample.Conj3ScatteredNormalZD

attribute [local instance] TopologyByExample.Conj3ScatteredNormalZD.instOrderBotOmegaOne
  TopologyByExample.Conj3ScatteredNormalZD.instSuccOrderOmegaOne

/-- The index set of the layers. -/
private abbrev W : Type := TopologyByExample.OrdinalCombinatorics.OmegaOne

/-- The index of the layer which stays closed and discrete. -/
private def one : W := succ ⊥

private theorem bot_lt_one : (⊥ : W) < one := lt_succ _

/-- The `i`-th point of a layer. -/
private def lp (α : W) (i : ℕ) : Point := (layerEquiv α i).val

private theorem level_lp (α : W) (i : ℕ) : (lp α i).level = α := (layerEquiv α i).property

private theorem lp_injective (α : W) : Function.Injective (lp α) :=
  Subtype.val_injective.comp (layerEquiv α).injective

private theorem exists_lp (p : Point) : ∃ i, p = lp p.level i :=
  ⟨(layerEquiv p.level).symm ⟨p, rfl⟩, by simp [lp]⟩

private theorem exists_enum (α : W) : ∃ e : ℕ → Point, below α ⊆ range e := by
  have : Nonempty Point := ⟨lp ⊥ 0⟩
  exact countable_iff_exists_subset_range.1 (countable_below α)

/-- Finite sets exhausting the points below a stage. -/
private def fin (α : W) (m : ℕ) : Finset Point := by
  classical
  exact ((Finset.range m).image (exists_enum α).choose).filter (·.level < α)

private theorem level_of_mem_fin {α : W} {m : ℕ} {q : Point} (hq : q ∈ fin α m) :
    q.level < α := by
  classical
  exact (Finset.mem_filter.1 hq).2

private theorem fin_mono {α : W} {m m' : ℕ} (h : m ≤ m') : fin α m ⊆ fin α m' := by
  classical
  exact Finset.filter_subset_filter _ (Finset.image_subset_image (Finset.range_mono h))

private theorem exists_mem_fin {α : W} {q : Point} (hq : q.level < α) :
    ∃ m, q ∈ fin α m := by
  classical
  obtain ⟨n, hn⟩ := (exists_enum α).choose_spec hq
  exact ⟨n + 1, Finset.mem_filter.2
    ⟨Finset.mem_image.2 ⟨n, Finset.self_mem_range_succ n, hn⟩, hq⟩⟩

variable (D : DiamondData)

/-! ### The recursion -/

/-- The sets to be accumulated at stage `α`: the bottom layer and the earlier guesses. -/
private def req (α : W) : ℕ → Set Point
  | 0 => layer ⊥
  | g + 1 => D.guess (enumLe α g).val \ layer one

/-- The union of the first neighbourhoods of finitely many earlier points. -/
private def exh (L : Point → ℕ → Set Point) (α : W) (m : ℕ) : Set Point :=
  ⋃ q ∈ fin α m, L q 0

/-- An admissible choice at step `s`: a point of the required set with a neighbourhood avoiding
what was already used and the second layer, together with a new bound. -/
private def Good (L : Point → ℕ → Set Point) (α : W) (m s : ℕ)
    (y : (Point × ℕ) × ℕ) : Prop :=
  y.1.1 ∈ req D α (Nat.unpair (Nat.unpair s).2).1 ∧ y.1.1.level < α ∧
    Disjoint (L y.1.1 y.1.2) (exh L α m ∪ layer one) ∧ m < y.2 ∧ L y.1.1 y.1.2 ⊆ exh L α y.2

open scoped Classical in
private def step (L : Point → ℕ → Set Point) (α : W) (s m : ℕ) :
    Option (Point × ℕ) × ℕ :=
  if h : ∃ y, Good D L α m s y then (some h.choose.1, h.choose.2) else (none, m + 1)

private def mark (L : Point → ℕ → Set Point) (α : W) : ℕ → ℕ
  | 0 => 0
  | s + 1 => (step D L α s (mark L α s)).2

private def piece (L : Point → ℕ → Set Point) (α : W) (s : ℕ) : Option (Point × ℕ) :=
  (step D L α s (mark D L α s)).1

private def body (L : Point → ℕ → Set Point) (α : W) (p : Point) (k : ℕ) : Set Point :=
  {q | q = p ∨ ∃ s x, k ≤ s ∧ p = lp α (Nat.unpair s).1 ∧ piece D L α s = some x ∧
    q ∈ L x.1 x.2}

private def stages : W → Point → ℕ → Set Point :=
  wellFounded_lt.fix fun α IH ↦ body D (fun q k ↦ {r | ∃ h : q.level < α, r ∈ IH q.level h q k}) α

private def N (p : Point) (k : ℕ) : Set Point := stages D p.level p k

private def lower (α : W) (q : Point) (k : ℕ) : Set Point :=
  {r | q.level < α ∧ r ∈ N D q k}

private theorem N_eq (p : Point) (k : ℕ) : N D p k = body D (lower D p.level) p.level p k := by
  have h : stages D p.level = body D (lower D p.level) p.level := by
    conv_lhs => rw [stages, WellFounded.fix_eq]
    refine congrArg (fun L ↦ body D L p.level) ?_
    funext q k
    ext r
    exact exists_prop
  exact congrFun (congrFun h p) k

private def pc (α : W) (s : ℕ) : Option (Point × ℕ) := piece D (lower D α) α s

private def mk (α : W) (s : ℕ) : ℕ := mark D (lower D α) α s

private def exhN (α : W) (m : ℕ) : Set Point := ⋃ q ∈ fin α m, N D q 0

private theorem lower_eq {α : W} {q : Point} (hq : q.level < α) (k : ℕ) :
    lower D α q k = N D q k := by
  ext r
  exact and_iff_right hq

private theorem exh_lower (α : W) (m : ℕ) : exh (lower D α) α m = exhN D α m :=
  iUnion₂_congr fun _ hq ↦ lower_eq D (level_of_mem_fin hq) 0

private theorem exhN_mono (α : W) {m m' : ℕ} (h : m ≤ m') : exhN D α m ⊆ exhN D α m' :=
  biUnion_subset_biUnion_left (fin_mono h)

private theorem mk_lt_succ (α : W) (s : ℕ) : mk D α s < mk D α (s + 1) := by
  change mk D α s < (step D (lower D α) α s (mk D α s)).2
  unfold step
  split_ifs with h
  · exact h.choose_spec.2.2.2.1
  · exact Nat.lt_succ_self _

private theorem mk_strictMono (α : W) : StrictMono (mk D α) :=
  strictMono_nat_of_lt_succ (mk_lt_succ D α)

private theorem pc_spec {α : W} {s : ℕ} {x : Point × ℕ} (hx : pc D α s = some x) :
    x.1 ∈ req D α (Nat.unpair (Nat.unpair s).2).1 ∧ x.1.level < α ∧
      Disjoint (N D x.1 x.2) (exhN D α (mk D α s) ∪ layer one) ∧
      N D x.1 x.2 ⊆ exhN D α (mk D α (s + 1)) := by
  change (step D (lower D α) α s (mk D α s)).1 = some x at hx
  change _ ∧ _ ∧ _ ∧ N D x.1 x.2 ⊆ exhN D α (step D (lower D α) α s (mk D α s)).2
  unfold step at hx ⊢
  split_ifs at hx ⊢ with h
  obtain rfl := Option.some.inj hx
  obtain ⟨h1, h2, h3, -, h5⟩ := h.choose_spec
  rw [lower_eq D h2, exh_lower] at h3 h5
  exact ⟨h1, h2, h3, h5⟩

private theorem mem_N_iff {p q : Point} {k : ℕ} :
    q ∈ N D p k ↔ q = p ∨ ∃ s x, k ≤ s ∧ p = lp p.level (Nat.unpair s).1 ∧
      pc D p.level s = some x ∧ q ∈ N D x.1 x.2 := by
  rw [N_eq]
  refine or_congr_right (exists₂_congr fun s x ↦ and_congr_right fun _ ↦ and_congr_right
    fun _ ↦ and_congr_right fun hx ↦ ?_)
  rw [lower_eq D (pc_spec D hx).2.1]

private theorem self_mem (p : Point) (k : ℕ) : p ∈ N D p k := (mem_N_iff D).2 (Or.inl rfl)

private theorem N_anti (p : Point) {k k' : ℕ} (h : k ≤ k') : N D p k' ⊆ N D p k := by
  intro q hq
  rcases (mem_N_iff D).1 hq with rfl | ⟨s, x, hs, hp, hx, hq⟩
  · exact self_mem D _ _
  · exact (mem_N_iff D).2 (Or.inr ⟨s, x, h.trans hs, hp, hx, hq⟩)

private theorem level_induction {P : Point → Prop}
    (h : ∀ p, (∀ q, q.level < p.level → P q) → P p) (p : Point) : P p :=
  (InvImage.wf Point.level wellFounded_lt).induction p h

private theorem eq_or_level_lt (p : Point) :
    ∀ (k : ℕ) (q : Point), q ∈ N D p k → q = p ∨ q.level < p.level := by
  induction p using level_induction with
  | h p ih =>
    intro k q hq
    rcases (mem_N_iff D).1 hq with rfl | ⟨s, x, -, -, hx, hq⟩
    · exact Or.inl rfl
    have hlt := (pc_spec D hx).2.1
    rcases ih x.1 hlt _ q hq with rfl | h
    · exact Or.inr hlt
    · exact Or.inr (h.trans hlt)

private theorem exists_N_subset (p : Point) :
    ∀ (k : ℕ) (q : Point), q ∈ N D p k → ∃ m, N D q m ⊆ N D p k := by
  induction p using level_induction with
  | h p ih =>
    intro k q hq
    rcases (mem_N_iff D).1 hq with rfl | ⟨s, x, hs, hp, hx, hq⟩
    · exact ⟨k, Subset.rfl⟩
    obtain ⟨m, hm⟩ := ih x.1 (pc_spec D hx).2.1 _ q hq
    exact ⟨m, fun r hr ↦ (mem_N_iff D).2 (Or.inr ⟨s, x, hs, hp, hx, hm hr⟩)⟩

private theorem exhN_level {α : W} {m : ℕ} {q : Point} (hq : q ∈ exhN D α m) :
    q.level < α := by
  obtain ⟨e, he, hq⟩ := mem_iUnion₂.1 hq
  have h := level_of_mem_fin he
  rcases eq_or_level_lt D e 0 q hq with rfl | h'
  · exact h
  · exact h'.trans h

/-! ### The space -/

/-- The space built from the diamond data. -/
private def Space (_D : DiamondData) : Type := Point

private instance : TopologicalSpace (Space D) where
  IsOpen U := ∀ p : Point, p ∈ (U : Set Point) → ∃ k, N D p k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hs ht p hp := by
    obtain ⟨k, hk⟩ := hs p hp.1
    obtain ⟨l, hl⟩ := ht p hp.2
    exact ⟨max k l, subset_inter ((N_anti D p (le_max_left _ _)).trans hk)
      ((N_anti D p (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨s, hs, hp⟩ := mem_sUnion.1 hp
    obtain ⟨k, hk⟩ := hS s hs p hp
    exact ⟨k, hk.trans (subset_sUnion_of_mem (S := S) hs)⟩

private def nbhd (p : Space D) (k : ℕ) : Set (Space D) := N D p k

private theorem isOpen_nbhd (p : Space D) (k : ℕ) : IsOpen (nbhd D p k) :=
  fun q hq ↦ exists_N_subset D p k q hq

private theorem mem_nbhd (p : Space D) (k : ℕ) : p ∈ nbhd D p k := self_mem D p k

private theorem basis (p : Space D) : (𝓝 p).HasBasis (fun _ ↦ True) (nbhd D p) := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨k, _, hk⟩ ↦
    mem_of_superset ((isOpen_nbhd D p k).mem_nhds (mem_nbhd D p k)) hk⟩⟩
  obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.1 hU
  obtain ⟨k, hk⟩ := hV p hp
  exact ⟨k, trivial, Subset.trans (α := Point) hk hVU⟩

private theorem isCompact_nbhd (p : Point) : ∀ k : ℕ, IsCompact (nbhd D p k) := by
  induction p using level_induction with
  | h p ih =>
    intro k
    refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_nbhd D p k))
    obtain ⟨K, -, hK⟩ := (basis D p).mem_iff.1 ((hU i₀).mem_nhds hi₀)
    let block (s : ℕ) : Set (Space D) :=
      {q : Point | k ≤ s ∧ p = lp p.level (Nat.unpair s).1 ∧
        ∃ x, pc D p.level s = some x ∧ q ∈ N D x.1 x.2}
    have hblock (s : ℕ) : IsCompact (block s) := by
      by_cases h : k ≤ s ∧ p = lp p.level (Nat.unpair s).1
      swap
      · convert isCompact_empty
        exact eq_empty_of_forall_notMem fun q hq ↦ h ⟨hq.1, hq.2.1⟩
      cases hx : pc D p.level s with
      | none =>
        convert isCompact_empty
        refine eq_empty_of_forall_notMem fun q ⟨_, _, x, hx', _⟩ ↦ ?_
        simp [hx] at hx'
      | some x =>
        convert ih x.1 (pc_spec D hx).2.1 x.2
        ext q
        refine ⟨fun ⟨_, _, y, hy, hq⟩ ↦ ?_, fun hq ↦ ⟨h.1, h.2, x, hx, hq⟩⟩
        obtain rfl := Option.some.inj (hx.symm.trans hy)
        exact hq
    have hsub : (⋃ s ∈ Finset.range K, block s) ⊆ nbhd D p k := by
      refine iUnion₂_subset fun s _ q ⟨hs, hp, x, hx, hq⟩ ↦ ?_
      exact (mem_N_iff D).2 (Or.inr ⟨s, x, hs, hp, hx, hq⟩)
    obtain ⟨t, ht⟩ := ((Finset.range K).isCompact_biUnion fun s _ ↦ hblock s).elim_finite_subcover
      U hU (hsub.trans hcov)
    classical
    refine ⟨insert i₀ t, fun q hq ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    rcases (mem_N_iff D).1 hq with rfl | ⟨s, x, hs, hp, hx, hq'⟩
    · exact Or.inl hi₀
    by_cases hsK : s < K
    · exact Or.inr (ht (mem_iUnion₂.2 ⟨s, Finset.mem_range.2 hsK, hs, hp, x, hx, hq'⟩))
    · exact Or.inl (hK ((mem_N_iff D).2 (Or.inr ⟨s, x, not_lt.1 hsK, hp, hx, hq'⟩)))

private theorem isOpen_exhN (α : W) (m : ℕ) : IsOpen (X := Space D) (exhN D α m) :=
  isOpen_biUnion fun q _ ↦ isOpen_nbhd D q 0

private theorem isCompact_exhN (α : W) (m : ℕ) : IsCompact (X := Space D) (exhN D α m) :=
  (fin α m).isCompact_biUnion fun q _ ↦ isCompact_nbhd D q 0

private theorem mem_exhN {α : W} {q : Point} (hq : q.level < α) :
    ∃ m, q ∈ exhN D α m := by
  obtain ⟨m, hm⟩ := exists_mem_fin hq
  exact ⟨m, mem_iUnion₂.2 ⟨q, hm, self_mem D q 0⟩⟩

private theorem separate {p q : Point} (hne : p ≠ q) (hle : p.level ≤ q.level) :
    ∃ m k, Disjoint (N D p m) (N D q k) := by
  rcases hle.lt_or_eq with h | h
  · obtain ⟨r, hr⟩ := mem_exhN D h
    obtain ⟨m, hm⟩ := isOpen_exhN D q.level r p hr
    refine ⟨m, r, disjoint_left.2 fun z hzp hzq ↦ ?_⟩
    have hz := hm hzp
    rcases (mem_N_iff D).1 hzq with rfl | ⟨s, x, hs, -, hx, hzx⟩
    · exact (exhN_level D hz).false
    exact (pc_spec D hx).2.2.1.le_bot
      ⟨hzx, Or.inl (exhN_mono D _ (hs.trans ((mk_strictMono D _).le_apply)) hz)⟩
  · refine ⟨0, 0, disjoint_left.2 fun z hzp hzq ↦ ?_⟩
    rcases (mem_N_iff D).1 hzp with rfl | ⟨s, x, -, hp, hx, hzx⟩
    · rcases eq_or_level_lt D q 0 z hzq with h' | h'
      exacts [hne h', h'.ne h]
    rcases (mem_N_iff D).1 hzq with rfl | ⟨s', x', -, hq, hx', hzx'⟩
    · rcases eq_or_level_lt D p 0 z hzp with h' | h'
      exacts [hne h'.symm, h'.ne h.symm]
    rw [← h] at hq hx'
    have hss : s ≠ s' := fun e ↦ hne (by rw [hp, hq, e])
    have key {a b : ℕ} (hab : a < b) {u v : Point × ℕ} (hu : pc D p.level a = some u)
        (hv : pc D p.level b = some v) (h₁ : z ∈ N D u.1 u.2) (h₂ : z ∈ N D v.1 v.2) : False :=
      (pc_spec D hv).2.2.1.le_bot
        ⟨h₂, Or.inl (exhN_mono D _ ((mk_strictMono D _).monotone hab) ((pc_spec D hu).2.2.2 h₁))⟩
    rcases hss.lt_or_gt with hlt | hlt
    exacts [key hlt hx hx' hzx hzx', key hlt hx' hx hzx' hzx]

private instance : T2Space (Space D) := by
  refine ⟨fun p q hne ↦ ?_⟩
  obtain ⟨m, k, h⟩ : ∃ m k, Disjoint (nbhd D p m) (nbhd D q k) := by
    rcases le_total (α := W) (Point.level p) (Point.level q) with h | h
    · exact separate D hne h
    · obtain ⟨m, k, hd⟩ := separate D hne.symm h
      exact ⟨k, m, hd.symm⟩
  exact ⟨_, _, isOpen_nbhd D p m, isOpen_nbhd D q k, mem_nbhd D p m, mem_nbhd D q k, h⟩

private instance : WeaklyLocallyCompactSpace (Space D) :=
  ⟨fun p ↦ ⟨nbhd D p 0, isCompact_nbhd D p 0,
    (isOpen_nbhd D p 0).mem_nhds (mem_nbhd D p 0)⟩⟩

private theorem isClosed_layer_one : IsClosed (X := Space D) (layer one) := by
  refine ⟨fun p hp ↦ ⟨0, fun z hz ↦ ?_⟩⟩
  rcases (mem_N_iff D).1 hz with rfl | ⟨s, x, -, -, hx, hzx⟩
  · exact hp
  exact fun h ↦ (pc_spec D hx).2.2.1.le_bot ⟨hzx, Or.inr h⟩

/-! ### Accumulation -/

/-- No finite union of neighbourhoods of earlier points covers `A`. -/
private def NC (α : W) (A : Set (Space D)) : Prop :=
  ∀ t : Finset Point, (∀ q ∈ t, q.level < α) → ¬ A ⊆ ⋃ q ∈ t, nbhd D q 0

private theorem acc {α : W} (hα : ⊥ < α) {g : ℕ} (hsub : ∀ q ∈ req D α g, q.level ≠ one)
    (h : NC D α (req D α g)) (i : ℕ) : (lp α i : Space D) ∈ closure (X := Space D) (req D α g) := by
  refine (mem_closure_iff_nhds_basis (basis D _)).2 fun k _ ↦ ?_
  let s := Nat.pair i (Nat.pair g k)
  have hks : k ≤ s := (Nat.right_le_pair g k).trans (Nat.right_le_pair _ _)
  have hi : (Nat.unpair s).1 = i := by simp [s]
  have hg : (Nat.unpair (Nat.unpair s).2).1 = g := by simp [s]
  have hex : ∃ y, Good D (lower D α) α (mk D α s) s y := by
    obtain ⟨a, ha, haE⟩ := not_subset.1 (h (fin α (mk D α s)) fun _ ↦ level_of_mem_fin)
    have halt : Point.level a < α := by
      cases g with
      | zero => exact (show Point.level a = ⊥ from ha).trans_lt hα
      | succ g => exact (D.guess_sub _ ha.1).trans_le (enumLe α g).property
    have hopen : IsOpen (X := Space D) (exhN D α (mk D α s) ∪ layer one)ᶜ :=
      ((isCompact_exhN D α _).isClosed.union (isClosed_layer_one D)).isOpen_compl
    obtain ⟨r, hr⟩ := hopen a fun hmem ↦ hmem.elim haE (hsub a ha)
    have hcov : nbhd D a r ⊆ ⋃ m, (exhN D α m : Set (Space D)) := by
      intro z hz
      refine mem_iUnion.2 (mem_exhN D ?_)
      rcases eq_or_level_lt D a r z hz with rfl | h'
      exacts [halt, h'.trans halt]
    obtain ⟨t, ht⟩ := (isCompact_nbhd D a r).elim_finite_subcover _
      (fun m ↦ isOpen_exhN D α m) hcov
    let m' := max (t.sup id) (mk D α s + 1)
    refine ⟨((a, r), m'), by rwa [hg], halt, ?_, ?_, ?_⟩
    · rw [lower_eq D halt, exh_lower]
      exact disjoint_left.2 fun z hz ↦ hr hz
    · exact (Nat.lt_succ_self _).trans_le (le_max_right _ _)
    · rw [lower_eq D halt, exh_lower]
      intro z hz
      obtain ⟨m, hm, hzm⟩ := mem_iUnion₂.1 (ht hz)
      exact exhN_mono D α ((Finset.le_sup (f := id) hm).trans (le_max_left _ _)) hzm
  obtain ⟨x, hx⟩ : ∃ x, pc D α s = some x := by
    refine ⟨hex.choose.1, ?_⟩
    change (step D (lower D α) α s (mk D α s)).1 = some _
    unfold step
    rw [dite_eq_left hex]
  have hx1 := (pc_spec D hx).1
  rw [hg] at hx1
  refine ⟨x.1, hx1, (mem_N_iff D).2 (Or.inr ⟨s, x, hks, ?_, ?_, self_mem D _ _⟩)⟩
  · rw [level_lp, hi]
  · rwa [level_lp]

/-! ### Persistence -/

/-- A set which is uncovered at stage `γ` and accumulated whenever it is uncovered stays
uncovered at all later stages. -/
private theorem persist {γ : W} {A : Set (Space D)} (h : NC D γ A)
    (hacc : ∀ β, γ ≤ β → NC D β A → ∀ i, (lp β i : Space D) ∈ closure A) (β : W)
    (hβ : γ ≤ β) : NC D β A := by
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro t ht hcov
    classical
    by_cases hlow : ∀ q ∈ t, Point.level q < γ
    · exact h t hlow hcov
    obtain ⟨q₀, hq₀, hmax⟩ := t.exists_max_image Point.level <| by
      obtain ⟨q, hq⟩ := not_forall.1 hlow
      exact ⟨q, (not_imp.1 hq).1⟩
    have hge : γ ≤ Point.level q₀ := by
      by_contra hc
      exact hlow fun q hq ↦ (hmax q hq).trans_lt (not_le.1 hc)
    have hlt := ht q₀ hq₀
    have hclosed : IsClosed (⋃ q ∈ t, nbhd D q 0) :=
      (t.isCompact_biUnion fun q _ ↦ isCompact_nbhd D q 0).isClosed
    have hsub (i : ℕ) : lp (Point.level q₀) i ∈ t := by
      have hmem := closure_minimal hcov hclosed
        (hacc _ hge (ih _ hlt hge) i)
      obtain ⟨q, hq, hz⟩ := mem_iUnion₂.1 hmem
      rcases eq_or_level_lt D q 0 _ hz with h' | h'
      · exact h' ▸ hq
      · rw [level_lp] at h'
        exact ((hmax q hq).not_gt h').elim
    exact infinite_range_of_injective (lp_injective (Point.level q₀))
      (t.finite_toSet.subset (range_subset_iff.2 hsub))

private theorem nc_bottom {β : W} (hβ : one ≤ β) : NC D β (layer ⊥) := by
  refine persist D (γ := one) (fun t ht hcov ↦ ?_) (fun α hα h i ↦ ?_) β hβ
  · have hsub : (⋃ q ∈ t, nbhd D q 0) ⊆ (t : Set Point) := by
      refine iUnion₂_subset fun q hq z hz ↦ ?_
      rcases eq_or_level_lt D q 0 z hz with rfl | h'
      · exact hq
      have : q.level = ⊥ := le_bot_iff.1 (lt_succ_iff.1 (ht q hq))
      exact (not_lt_bot (this ▸ h')).elim
    have hinf : (layer ⊥ : Set Point).Infinite :=
      (infinite_range_of_injective (lp_injective ⊥)).mono (range_subset_iff.2 (level_lp ⊥))
    exact hinf (t.finite_toSet.subset (hcov.trans hsub))
  · refine acc D (bot_lt_one.trans_le hα) (g := 0) (fun q hq ↦ ?_) h i
    exact (show q.level = ⊥ from hq).trans_ne bot_lt_one.ne

/-- A set avoiding the second layer which is guessed correctly and uncovered at stage `γ` is
accumulated by every point from stage `γ` on. -/
private theorem tail {γ : W} {A : Set Point} (hA : D.guess γ \ layer one = A)
    (h : NC D γ A) {p : Point} (hp : γ ≤ p.level) : (p : Space D) ∈ closure (X := Space D) A := by
  have hbot : ⊥ < γ := by
    refine bot_lt_iff_ne_bot.2 fun hγ ↦ h ∅ (by simp) fun q hq ↦ ?_
    have hq' : q ∈ D.guess γ := (hA.symm ▸ hq : q ∈ D.guess γ \ layer one).1
    have := D.guess_sub γ hq'
    exact (not_lt_bot (hγ ▸ this : Point.level (show Point from q) < ⊥)).elim
  have hacc : ∀ β, γ ≤ β → NC D β A → ∀ i, (lp β i : Space D) ∈ closure (X := Space D) A := by
    intro β hβ hβA i
    obtain ⟨g, hg⟩ := enumLe_surjective β ⟨γ, hβ⟩
    have hreq : req D β (g + 1) = A := by
      change D.guess (enumLe β g).val \ layer one = A
      rw [hg]
      exact hA
    have := acc D (hbot.trans_le hβ) (g := g + 1) (fun q hq ↦ ?_) (hreq.symm ▸ hβA) i
    · rwa [hreq] at this
    · rw [hreq] at hq
      exact (hA.symm ▸ hq : q ∈ D.guess γ \ layer one).2
  obtain ⟨i, hi⟩ := exists_lp p
  rw [hi]
  exact hacc _ hp (persist D h hacc _ hp) i

private theorem exists_tail {S : Set Point} (hS : ∀ q ∈ S, q.level ≠ one) (hunc : ¬ S.Countable) :
    ∃ γ : W, ∀ p : Point, γ ≤ p.level →
      (p : Space D) ∈ closure (X := Space D) (S ∩ below γ) := by
  have hex (β : W) : ∃ q ∈ S, β < q.level := by
    by_contra h
    refine hunc ((countable_below (succ β)).mono fun q hq ↦
      show q.level < succ β from lt_succ_of_le ?_)
    exact not_lt.1 fun hlt ↦ h ⟨q, hq, hlt⟩
  choose f hfS hf using hex
  have hcf : Order.cof W ≠ Cardinal.aleph0 := cof_omegaOne_ne_aleph0
  have hC : IsClub {γ : W | ∀ β < γ, (f β).level < γ} :=
    IsClub.diag hcf fun β ↦ isClub_Ioi (f β).level
  obtain ⟨γ, hγ, hγC, hγbot⟩ := D.stationary S (hC.inter hcf (isClub_Ioi (⊥ : W)))
  have hA : D.guess γ \ layer one = S ∩ below γ := by
    rw [show D.guess γ = S ∩ below γ from hγ]
    exact sdiff_eq_left.2 (disjoint_left.2 fun q hq h ↦ hS q hq.1 h)
  refine ⟨γ, fun p hp ↦ tail D hA (fun t ht hcov ↦ ?_) hp⟩
  obtain ⟨β, hβγ, hβ⟩ : ∃ β < γ, ∀ q ∈ t, Point.level q ≤ β := by
    rcases t.eq_empty_or_nonempty with rfl | hne
    · exact ⟨⊥, hγbot, by simp⟩
    obtain ⟨q₀, hq₀, hmax⟩ := t.exists_max_image Point.level hne
    exact ⟨_, ht q₀ hq₀, hmax⟩
  have hfγ : f β ∈ S ∩ below γ := ⟨hfS β, hγC β hβγ⟩
  obtain ⟨q, hq, hz⟩ := mem_iUnion₂.1 (hcov hfγ)
  have hle : (f β).level ≤ β := by
    rcases eq_or_level_lt D q 0 _ hz with h' | h'
    · exact h' ▸ hβ q hq
    · exact h'.le.trans (hβ q hq)
  exact (hf β).not_ge hle

/-! ### The three properties -/

private theorem feeblyCompact :
    TopologyByExample.OpenProblems.PearlTopologyProceedings1.IsFeeblyCompact (Space D) := by
  intro U hU hfin
  have hiso (n : ℕ) : ∃ x : Point, x ∈ (U n : Set Point) ∧ x.level = ⊥ := by
    obtain ⟨p, hp⟩ := (hU n).2
    obtain ⟨i, hi⟩ := exists_lp p
    have hmem : (p : Space D) ∈ closure (X := Space D) (layer ⊥) := by
      rcases eq_or_ne (Point.level p) ⊥ with h | h
      · exact subset_closure (X := Space D) h
      have hone : one ≤ Point.level p := succ_le_of_lt (bot_lt_iff_ne_bot.2 h)
      have := acc D (bot_lt_one.trans_le hone) (g := 0)
        (fun q hq ↦ (show q.level = ⊥ from hq).trans_ne bot_lt_one.ne)
        (nc_bottom D hone) i
      rwa [show (p : Space D) = lp (Point.level p) i from hi]
    exact mem_closure_iff.1 hmem (U n) (hU n).1 hp
  choose x hxU hx using hiso
  -- The chosen isolated points have a limit point.
  have hcluster : ∃ p : Space D, ∀ V ∈ 𝓝 p, ((V : Set Point) ∩ range x).Infinite := by
    by_contra hno
    have hrange : (range x).Infinite := by
      intro hf
      obtain ⟨y, hy⟩ : ∃ y : range x, {n | (⟨x n, mem_range_self n⟩ : range x) = y}.Infinite := by
        have := hf.to_subtype
        obtain ⟨y, hy⟩ := Finite.exists_infinite_fiber fun n ↦
          (⟨x n, mem_range_self n⟩ : range x)
        exact ⟨y, infinite_coe_iff.1 hy⟩
      obtain ⟨V, hV, hVfin⟩ := hfin (show Space D from y.val)
      refine hy (hVfin.subset fun n hn ↦ ⟨x n, hxU n, ?_⟩)
      rw [show x n = y.val from congrArg Subtype.val hn]
      exact mem_of_mem_nhds hV
    have hcomp {K : Set (Space D)} (hK : IsCompact K) : ((K : Set Point) ∩ range x).Finite := by
      choose V hV hVfin using fun p : Space D ↦
        show ∃ V ∈ 𝓝 p, ((V : Set Point) ∩ range x).Finite by
          by_contra h
          exact hno ⟨p, fun V hV hf ↦ h ⟨V, hV, hf⟩⟩
      obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover V fun p _ ↦ hV p
      refine (t.finite_toSet.biUnion fun p _ ↦ hVfin p).subset fun z hz ↦ ?_
      obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 (ht hz.1)
      exact mem_iUnion₂.2 ⟨p, hp, hzp, hz.2⟩
    obtain ⟨γ, hγ, hγbot⟩ := D.stationary (range x) (isClub_Ioi (⊥ : W))
    have hA : D.guess γ \ layer one = range x := by
      have hsub : range x ⊆ below γ := range_subset_iff.2 fun n ↦ (hx n).trans_lt hγbot
      rw [show D.guess γ = range x ∩ below γ from hγ, inter_eq_left.2 hsub]
      refine sdiff_eq_left.2 (disjoint_left.2 ?_)
      rintro _ ⟨n, rfl⟩ h
      exact bot_lt_one.ne ((hx n).symm.trans h)
    have hnc : NC D γ (range x) := by
      intro t _ hcov
      have := hcomp (t.isCompact_biUnion fun q _ ↦ isCompact_nbhd D q 0)
      exact hrange (this.subset fun z hz ↦ ⟨hcov hz, hz⟩)
    have hcl := tail D hA hnc (p := lp γ 0) (level_lp γ 0).ge
    refine hno ⟨lp γ 0, fun V hV hf ↦ ?_⟩
    obtain ⟨k, -, hk⟩ := (basis D _).mem_iff.1 hV
    let F : Set (Space D) := (V : Set Point) ∩ range x ∩ {q : Point | q ≠ lp γ 0}
    have hfinite : IsClosed F :=
      (show Set.Finite (α := Space D) F from hf.inter_of_left _).isClosed
    have hne : (lp γ 0 : Point) ∉ range x := by
      rintro ⟨n, hn⟩
      have h := congrArg Point.level (show x n = lp γ 0 from hn)
      rw [hx, level_lp] at h
      exact hγbot.ne h
    obtain ⟨z, ⟨hzk, hzF⟩, hzx⟩ := (mem_closure_iff (X := Space D)).1 hcl _
      ((isOpen_nbhd D (lp γ 0) k).inter hfinite.isOpen_compl)
      ⟨mem_nbhd D _ _, fun h ↦ h.right rfl⟩
    exact hzF ⟨⟨hk hzk, hzx⟩, fun h ↦ hne ((show z = lp γ 0 from h) ▸ hzx)⟩
  obtain ⟨p, hp⟩ := hcluster
  obtain ⟨V, hV, hVfin⟩ := hfin p
  have himg : (x '' {n | (U n ∩ V).Nonempty}).Finite := hVfin.image x
  have hrest : ((V : Set Point) ∩ range x).Finite := by
    refine himg.subset ?_
    rintro _ ⟨hzV, n, rfl⟩
    exact ⟨n, ⟨x n, hxU n, hzV⟩, rfl⟩
  exact hp V hV hrest

private theorem not_normal : ¬ NormalSpace (Space D) := by
  intro _
  let e : ℕ → Space D := lp one
  have hclosed : IsClosed (range e) := by
    have : range e = (layer one : Set Point) := by
      refine Subset.antisymm (range_subset_iff.2 (level_lp one)) fun p hp ↦ ?_
      obtain ⟨i, hi⟩ := exists_lp p
      exact ⟨i, (show p = lp one i from (show p.level = one from hp) ▸ hi).symm⟩
    rw [this]
    exact isClosed_layer_one D
  have hdisc : IsClosedEmbedding e := by
    refine .of_continuous_injective_isClosedMap continuous_of_discreteTopology
      (lp_injective one) fun F _ ↦ ?_
    refine ⟨isOpen_iff_forall_mem_open.2 fun p hp ↦ ?_⟩
    by_cases hpr : p ∈ range e
    swap
    · exact ⟨(range e)ᶜ, compl_subset_compl.2 (image_subset_range _ _), hclosed.isOpen_compl, hpr⟩
    obtain ⟨i, rfl⟩ := hpr
    refine ⟨nbhd D (e i) 0, fun z hz hzF ↦ ?_, isOpen_nbhd D _ _, mem_nbhd D _ _⟩
    obtain ⟨j, hj, rfl⟩ := hzF
    rcases eq_or_level_lt D (e i) 0 _ hz with h | h
    · exact hp ⟨j, hj, h⟩
    · exact h.ne ((level_lp one j).trans (level_lp one i).symm)
  obtain ⟨f, hf⟩ := ContinuousMap.exists_extension hdisc
    ⟨fun n : ℕ ↦ (n : ℝ), continuous_of_discreteTopology⟩
  have hfe (n : ℕ) : f (e n) = n := DFunLike.congr_fun hf n
  let U (n : ℕ) : Set (Space D) := f ⁻¹' Metric.ball (n : ℝ) (1 / 2)
  refine feeblyCompact D U (fun n ↦ ⟨Metric.isOpen_ball.preimage f.continuous,
    e n, by simp [U, hfe]⟩) fun p ↦ ?_
  refine ⟨f ⁻¹' Metric.ball (f p) (1 / 2),
    (Metric.isOpen_ball.preimage f.continuous).mem_nhds (by simp), ?_⟩
  obtain ⟨M, hM⟩ := exists_nat_gt (f p + 1)
  refine (finite_Iio M).subset fun n ⟨z, hzU, hzV⟩ ↦ ?_
  have h₁ : |f z - n| < 1 / 2 := hzU
  have h₂ : |f z - f p| < 1 / 2 := hzV
  rw [abs_lt] at h₁ h₂
  have : (n : ℝ) < M := by linarith [h₁.1, h₂.2]
  exact_mod_cast this

private theorem rcPerfect (U : Set (Space D)) (hU : IsOpen U) :
    ∃ F : ℕ → Set (Space D), (∀ n, F n = closure (interior (F n))) ∧ ⋃ n, F n = U := by
  have hclopen (p : Space D) (k : ℕ) : nbhd D p k = closure (interior (nbhd D p k)) := by
    rw [(isOpen_nbhd D p k).interior_eq, (isCompact_nbhd D p k).isClosed.closure_eq]
  suffices ∃ C : Set (Set (Space D)), C.Countable ∧ (∀ R ∈ C, R = closure (interior R)) ∧
      ⋃₀ C = U by
    obtain ⟨C, hC, hreg, hUC⟩ := this
    obtain ⟨F, hF⟩ := (hC.insert ∅).exists_eq_range (insert_nonempty _ _)
    refine ⟨F, fun n ↦ ?_, ?_⟩
    · have : F n ∈ insert ∅ C := hF.symm ▸ mem_range_self n
      rcases this with h | h
      · simp [h]
      · exact hreg _ h
    · rw [← sUnion_range, ← hF, sUnion_insert, empty_union, hUC]
  choose k hk using fun p : U ↦ (basis D p.val).mem_iff.1 (hU.mem_nhds p.property)
  have small (R : Set (Space D)) (hR : R = closure (interior R)) (hRU : R ⊆ U)
      (hrest : Set.Countable (α := Space D) (U \ R)) :
      ∃ C : Set (Set (Space D)), C.Countable ∧ (∀ R ∈ C, R = closure (interior R)) ∧
        ⋃₀ C = U := by
    have : Countable (Subtype (α := Space D) fun p ↦ p ∈ U \ R) := hrest.to_subtype
    let c (p : (U \ R : Set (Space D))) : Set (Space D) :=
      nbhd D p.val (k ⟨p.val, p.property.left⟩)
    refine ⟨insert R (range c), (countable_range c).insert _, ?_,
      Subset.antisymm ?_ fun p hp ↦ ?_⟩
    · rintro _ (rfl | ⟨p, rfl⟩)
      exacts [hR, hclopen _ _]
    · refine sUnion_subset ?_
      rintro _ (rfl | ⟨p, rfl⟩)
      exacts [hRU, (hk ⟨p.val, p.property.left⟩).right]
    by_cases hpR : p ∈ R
    · exact ⟨R, mem_insert _ _, hpR⟩
    exact ⟨_, mem_insert_of_mem _ ⟨⟨p, hp, hpR⟩, rfl⟩, mem_nbhd D _ _⟩
  by_cases hUc : Set.Countable (α := Space D) U
  · exact small ∅ (by simp) (empty_subset _) (hUc.mono sdiff_subset)
  by_cases hUu : U = univ
  · exact ⟨{univ}, countable_singleton _, by simp, by simp [hUu]⟩
  -- The complement of an uncountable open set is countable.
  have hcompl : Set.Countable (α := Point) (Uᶜ : Set (Space D)) := by
    by_contra hc
    let S : Set Point := (Uᶜ : Set (Space D)) \ (layer one : Set Point)
    have hS : ¬ S.Countable := fun h ↦
      hc ((h.union (countable_below (succ one))).mono fun q hq ↦ by
        by_cases h1 : q.level = one
        · exact Or.inr (show q.level < succ one from h1 ▸ lt_succ _)
        · exact Or.inl ⟨hq, h1⟩)
    obtain ⟨γ, hγ⟩ := exists_tail D (S := S) (fun q hq ↦ hq.right) hS
    refine hUc ((countable_below γ).mono fun p hp ↦ ?_)
    by_contra hpγ
    have : (p : Space D) ∈ Uᶜ := closure_minimal (X := Space D) (t := Uᶜ)
      (inter_subset_left.trans sdiff_subset) hU.isClosed_compl (hγ p (not_lt.1 hpγ))
    exact this hp
  obtain ⟨β₀, hβ₀⟩ := exists_bound_below_of_countable hcompl
  let β := max β₀ (succ one)
  let S : Set Point := {q | β ≤ q.level}
  have hSU : S ⊆ (U : Set Point) := fun q hq ↦ by
    by_contra hqU
    exact ((le_max_left _ _).trans hq).not_gt (show q.level < β₀ from hβ₀ hqU)
  have hS : ¬ S.Countable := fun h ↦ by
    have : (univ : Set Point).Countable :=
      (h.union (countable_below β)).mono fun q _ ↦ (le_or_gt β q.level).imp id id
    have := countable_univ_iff.1 this
    have hle := Cardinal.mk_le_aleph0_iff.2 this
    rw [cardinal_point] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hSone : ∀ q ∈ S, q.level ≠ one := fun q hq h ↦
    (lt_succ one).not_ge (((le_max_right _ _).trans hq).trans h.le)
  obtain ⟨γ, hγ⟩ := exists_tail D hSone hS
  -- A countable set `B ⊆ U` of high points whose closure contains a tail.
  let B : Set (Space D) := S ∩ below γ
  have hBne : B.Nonempty := by
    have h := hγ (lp γ 0) (level_lp γ 0).ge
    exact closure_nonempty_iff.1 ⟨_, h⟩
  have hBc : B.Countable := (countable_below γ).mono inter_subset_right
  obtain ⟨b, hb⟩ := hBc.exists_eq_range hBne
  have hFne : (Uᶜ : Set (Space D)).Nonempty := nonempty_compl.2 hUu
  obtain ⟨f, hf⟩ := Set.Countable.exists_eq_range (α := Space D) (s := Uᶜ) hcompl hFne
  have hbB (n : ℕ) : b n ∈ B := hb.symm ▸ mem_range_self n
  have hfU (n : ℕ) : f n ∈ Uᶜ := hf.symm ▸ mem_range_self n
  let K (n : ℕ) : Set (Space D) := ⋃ m ∈ Finset.range (n + 1), nbhd D (f m) 0
  have hKc (n : ℕ) : IsClosed (K n) :=
    ((Finset.range (n + 1)).isCompact_biUnion fun m _ ↦ isCompact_nbhd D (f m) 0).isClosed
  have hbK (n : ℕ) : b n ∈ U \ K n := by
    refine ⟨hSU (hbB n).1, fun h ↦ ?_⟩
    obtain ⟨m, -, hz⟩ := mem_iUnion₂.1 h
    have hfm : Point.level (f m) < β :=
      (show Point.level (f m) < β₀ from hβ₀ (hfU m)).trans_le (le_max_left _ _)
    have hbn : β ≤ Point.level (b n) := (hbB n).1
    rcases eq_or_level_lt D (f m) 0 _ hz with h' | h'
    · exact (h' ▸ hbn).not_gt hfm
    · exact hbn.not_gt (h'.trans hfm)
  choose r hr using fun n ↦ (basis D (b n)).mem_iff.1 ((hU.sdiff (hKc n)).mem_nhds (hbK n))
  let V : Set (Space D) := ⋃ n, nbhd D (b n) (r n)
  have hV : IsOpen V := isOpen_iUnion fun n ↦ isOpen_nbhd D _ _
  have hVU : closure V ⊆ U := by
    intro p hp
    by_contra hpU
    obtain ⟨m, hm⟩ : p ∈ range f := hf ▸ hpU
    let P : Set (Space D) := ⋃ n ∈ Finset.range m, nbhd D (b n) (r n)
    have hP : IsClosed P :=
      ((Finset.range m).isCompact_biUnion fun n _ ↦ isCompact_nbhd D (b n) (r n)).isClosed
    have hpP : p ∉ P := fun h ↦ by
      obtain ⟨n, -, hz⟩ := mem_iUnion₂.1 h
      exact hpU ((hr n).2 hz).1
    obtain ⟨z, ⟨hzp, hzP⟩, hzV⟩ := mem_closure_iff.1 hp _
      ((isOpen_nbhd D p 0).inter hP.isOpen_compl) ⟨mem_nbhd D _ _, hpP⟩
    obtain ⟨n, hzn⟩ := mem_iUnion.1 hzV
    rcases lt_or_ge n m with h | h
    · exact hzP (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 h, hzn⟩)
    refine ((hr n).2 hzn).2 (mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (Nat.lt_succ_of_le h), ?_⟩)
    exact hm.symm ▸ hzp
  refine small (closure V) ?_ hVU ?_
  · exact Subset.antisymm (closure_mono (interior_maximal subset_closure hV))
      (closure_minimal interior_subset isClosed_closure)
  refine (countable_below γ).mono fun p hp ↦ ?_
  by_contra hpγ
  refine hp.2 (closure_mono (?_ : B ⊆ V) (hγ p (not_lt.1 hpγ)))
  intro z hz
  obtain ⟨n, rfl⟩ : z ∈ range b := hb ▸ hz
  exact mem_iUnion.2 ⟨n, mem_nbhd D _ _⟩

/-! ### The theorem -/

open TopologyByExample.OpenProblems.PearlTopologyProceedings1
  (PearlB26FeeblyCompactRcPerfectNonnormalZfc) in
/-- Under diamond there is a regular `T₁`, feebly compact, RC-perfect space which is not
normal. -/
public theorem proved (h : OrdinalCombinatorics.Diamond) :
    PearlB26FeeblyCompactRcPerfectNonnormalZfc := by
  obtain ⟨D⟩ := Diamond.exists_diamondData h
  exact ⟨Space D, inferInstance, inferInstance, inferInstance, feeblyCompact D, not_normal D,
    rcPerfect D⟩

/-- The hypothesis of `proved` is consistent with ZFC. -/
public def consistent :
    TopologyByExample.Forcing.ConsistentWithZFC OrdinalCombinatorics.Diamond :=
  TopologyByExample.Forcing.diamondIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.TbeOp4295
