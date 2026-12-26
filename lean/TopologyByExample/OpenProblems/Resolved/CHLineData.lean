/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.Perfect
import TopologyByExample.OpenProblems.Resolved.RigidSubset

/-!
# Neighbourhood systems on the real line under the continuum hypothesis

The real line is coloured by natural numbers so that every uncountable closed set has uncountably
many points of each colour, and a reflexive and transitive relation says which colours are seen by
a colour. Under the continuum hypothesis we fix a well-order of the real line in which every point
has only countably many predecessors. By recursion we choose for each point `x` a decreasing
sequence of neighbourhoods. They consist of `x` and of smaller points with colours seen by the
colour of `x`, they are closed in the real line, their diameters converge to zero, and they contain
a neighbourhood of each of their points. At each step countably many sets with `x` in their closure
in the real line are given, and all neighbourhoods of `x` meet each of them. We take the sets that
are defined from finite sequences of earlier neighbourhoods and an earlier countable set of
finite tuples.

This is a variant of a construction of Juhász, Kunen and Rudin.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CHLine

/-- The set of the coordinates with index `r₀` of those members of a sequence of tuples that lie in
a product of sets. -/
def trace {n : ℕ} (E : ℕ → Fin n → ℝ) (r₀ : Fin n) (W : Fin n → Set ℝ) : Set ℝ :=
  {v | ∃ i, v = E i r₀ ∧ ∀ r, E i r ∈ W r}

/-- The sets that are used at the step of a point. -/
def Used (lt : ℝ → ℝ → Prop) (B : ℝ → ℕ → Set ℝ) (x : ℝ) : Set (Set ℝ) :=
  {univ} ∪ (range fun p : ℚ × ℚ ↦ Ioo (p.1 : ℝ) p.2) ∪ ⋃ z ∈ {z | lt z x}, range (B z)

/-- The well-order, the colours and the neighbourhoods. -/
structure Data (Sees : ℕ → ℕ → Prop) where
  /-- a well-order of the real line -/
  lt : ℝ → ℝ → Prop
  /-- the relation is a well-order -/
  wo : IsWellOrder ℝ lt
  /-- there are only countably many smaller points -/
  countable_lt : ∀ x, {y | lt y x}.Countable
  /-- the colours -/
  c : ℝ → ℕ
  /-- all colours occur often -/
  colour : ∀ (k : ℕ) (Q : Set ℝ), IsClosed Q → ¬Q.Countable → ¬{x ∈ Q | c x = k}.Countable
  /-- an enumeration of the sequences of finite tuples -/
  en : ℝ → Σ n : ℕ, ℕ → Fin n → ℝ
  /-- every sequence of finite tuples occurs -/
  en_surjective : Function.Surjective en
  /-- the neighbourhoods -/
  B : ℝ → ℕ → Set ℝ
  /-- a point is in its neighbourhoods -/
  self_mem : ∀ x n, x ∈ B x n
  /-- the neighbourhoods are small -/
  dist_lt : ∀ x n, ∀ y ∈ B x n, dist y x < 1 / ((n : ℝ) + 1)
  /-- the neighbourhoods decrease -/
  anti : ∀ x, Antitone (B x)
  /-- the neighbourhoods are closed in the real line -/
  closed : ∀ x n, IsClosed (B x n)
  /-- the colours in a neighbourhood -/
  sees : ∀ x n, ∀ y ∈ B x n, Sees (c x) (c y)
  /-- the neighbourhoods are open -/
  nbhd : ∀ x n, ∀ y ∈ B x n, ∃ m, B y m ⊆ B x n
  /-- the neighbourhoods meet the given sets -/
  hit : ∀ x y, lt y x → ∀ (r₀ : Fin (en y).1) (W : Fin (en y).1 → Set ℝ),
    (∀ r, W r ∈ Used lt B x) → (∀ v ∈ trace (en y).2 r₀ W, lt v x ∧ Sees (c x) (c v)) →
    x ∈ closure (trace (en y).2 r₀ W) → ∀ n, ∃ v ∈ trace (en y).2 r₀ W, v ∈ B x n

private theorem continuum_le {C : Set ℝ} (hC : IsClosed C) (h : ¬C.Countable) : 𝔠 ≤ #C := by
  obtain ⟨f, hf, -, hi⟩ := hC.exists_nat_bool_injection_of_not_countable h
  have h1 : #(ℕ → Bool) ≤ #C := Cardinal.mk_le_of_injective
    (f := fun a ↦ (⟨f a, hf (mem_range_self a)⟩ : C)) fun a b hab ↦ hi (congrArg Subtype.val hab)
  refine le_trans (le_of_eq ?_) h1
  simp

private theorem exists_colour : ∃ c : ℝ → ℕ, ∀ (k : ℕ) (Q : Set ℝ), IsClosed Q → ¬Q.Countable →
    ¬{x ∈ Q | c x = k}.Countable := by
  classical
  let I : Type := {p : ℕ × (ℕ → ℝ) × ℝ // ¬(closure (range p.2.1)).Countable}
  have hI : #I ≤ 𝔠 := by
    refine (Cardinal.mk_subtype_le _).trans (le_of_eq ?_)
    simp [Cardinal.mk_real, Cardinal.continuum_power_aleph0, Cardinal.aleph0_mul_continuum]
  obtain ⟨g, hg, hinj⟩ := RigidSubset.exists_unrelated_choice hI
    (fun p ↦ closure (range p.val.2.1)) (fun p ↦ continuum_le isClosed_closure p.property)
    (fun _ x _ y ↦ x = y)
    fun j z r ↦ (countable_singleton z).mono (by rintro w ⟨-, h | h⟩ <;> simp [h])
  have hinj' {p q : I} (h : g p = g q) : p = q := by
    by_contra hne
    exact hinj p q hne h
  let c (x : ℝ) : ℕ := if h : ∃ p, g p = x then h.choose.val.1 else 0
  have hc (p : I) : c (g p) = p.val.1 := by
    have h : ∃ q, g q = g p := ⟨p, rfl⟩
    have h' : c (g p) = h.choose.val.1 := dite_eq_left h
    rw [h', hinj' h.choose_spec]
  refine ⟨c, fun k Q hQ hQc h ↦ ?_⟩
  obtain ⟨t, htQ, htc, htd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    Q).exists_countable_dense_subset
  have hne : t.Nonempty := by
    refine ne_empty_iff_nonempty.mp ?_
    rintro rfl
    rw [closure_empty] at htd
    exact hQc (countable_empty.mono htd)
  obtain ⟨S, rfl⟩ := htc.exists_eq_range hne
  let p (v : ℝ) : I := ⟨(k, S, v), fun h' ↦ hQc (h'.mono htd)⟩
  have h1 : (range fun v ↦ g (p v)).Countable := by
    refine h.mono ?_
    rintro _ ⟨v, rfl⟩
    exact ⟨closure_minimal htQ hQ (hg (p v)), hc (p v)⟩
  have h2 : Function.Injective fun v ↦ g (p v) := fun v w hvw ↦ by
    have := congrArg (fun q : I ↦ q.val.2.2) (hinj' hvw)
    exact this
  rw [← image_univ] at h1
  exact Cardinal.not_countable_real (countable_of_injective_of_countable_image h2.injOn h1)

/-- The properties of the neighbourhoods of a point `x`, where `B` gives the neighbourhoods of the
smaller points. -/
private structure Good (Sees : ℕ → ℕ → Prop) (lt : ℝ → ℝ → Prop) (c : ℝ → ℕ)
    (B : ℝ → ℕ → Set ℝ) (x : ℝ) (b : ℕ → Set ℝ) : Prop where
  self_mem : ∀ n, x ∈ b n
  dist_lt : ∀ n, ∀ y ∈ b n, dist y x < 1 / ((n : ℝ) + 1)
  anti : Antitone b
  closed : ∀ n, IsClosed (b n)
  sees : ∀ n, ∀ y ∈ b n, Sees (c x) (c y)
  nbhd : ∀ n, ∀ y ∈ b n, y = x ∨ (lt y x ∧ ∃ m, B y m ⊆ b n)

variable {Sees : ℕ → ℕ → Prop} (hr : ∀ k, Sees k k) (ht : ∀ k j i, Sees k j → Sees j i → Sees k i)

include hr ht in
private theorem exists_step {lt : ℝ → ℝ → Prop} (hlt : IsWellOrder ℝ lt) (c : ℝ → ℕ)
    (B : ℝ → ℕ → Set ℝ) (x : ℝ) (hB : ∀ y, lt y x → Good Sees lt c B y (B y))
    (𝒟 : Set (Set ℝ)) (h𝒟 : 𝒟.Countable) :
    ∃ b, Good Sees lt c B x b ∧ ∀ D ∈ 𝒟, (∀ v ∈ D, lt v x ∧ Sees (c x) (c v)) →
      x ∈ closure D → ∀ n, ∃ v ∈ D, v ∈ b n := by
  have htr (a b d : ℝ) (h1 : lt a b) (h2 : lt b d) : lt a d := IsTrans.trans _ _ _ h1 h2
  let 𝒱 : Set (Set ℝ) := {D ∈ 𝒟 | (∀ v ∈ D, lt v x ∧ Sees (c x) (c v)) ∧ x ∈ closure D}
  rcases 𝒱.eq_empty_or_nonempty with h𝒱 | h𝒱
  · refine ⟨fun _ ↦ {x}, ⟨fun _ ↦ rfl, ?_, fun _ _ _ ↦ le_rfl, fun _ ↦ isClosed_singleton, ?_,
      fun _ y hy ↦ Or.inl hy⟩, fun D hD h1 h2 ↦ ?_⟩
    · rintro n _ rfl
      rw [dist_self]
      positivity
    · rintro n _ rfl
      exact hr _
    · have : D ∈ 𝒱 := ⟨hD, h1, h2⟩
      rw [h𝒱] at this
      exact this.elim
  obtain ⟨A, hA⟩ := (h𝒟.mono (sep_subset _ _)).exists_eq_range h𝒱
  have hA' (i : ℕ) : A i ∈ 𝒱 := hA.ge (mem_range_self i)
  have hpos (j : ℕ) : (0 : ℝ) < 1 / (2 * ((j : ℝ) + 1)) := by positivity
  have he (j : ℕ) : ∃ e ∈ A j.unpair.1, dist e x < 1 / (2 * ((j : ℝ) + 1)) := by
    obtain ⟨e, he, hd⟩ := Metric.mem_closure_iff.mp (hA' j.unpair.1).2.2 _ (hpos j)
    exact ⟨e, he, by rwa [dist_comm]⟩
  choose e heA hed using he
  have hex (j : ℕ) : lt (e j) x := ((hA' _).2.1 _ (heA j)).1
  let K (j : ℕ) : Set ℝ := B (e j) (2 * j + 1)
  have hK (j : ℕ) : ∀ y ∈ K j, dist y x < 1 / ((j : ℝ) + 1) := fun y hy ↦ by
    have h1 := (hB _ (hex j)).dist_lt _ y hy
    have h2 : (1 : ℝ) / (((2 * j + 1 : ℕ) : ℝ) + 1) = 1 / (2 * ((j : ℝ) + 1)) := by
      push_cast; ring_nf
    rw [h2] at h1
    have h3 : (1 : ℝ) / (2 * ((j : ℝ) + 1)) + 1 / (2 * ((j : ℝ) + 1)) = 1 / ((j : ℝ) + 1) := by
      field_simp; norm_num
    exact (dist_triangle _ _ _).trans_lt ((add_lt_add h1 (hed j)).trans_eq h3)
  let b (n : ℕ) : Set ℝ := insert x (⋃ j ∈ Ici n, K j)
  have hbK {n : ℕ} {y : ℝ} (hy : y ∈ b n) : y = x ∨ ∃ j, n ≤ j ∧ y ∈ K j := by
    rcases hy with h | h
    · exact Or.inl h
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
      exact Or.inr ⟨j, hj, h⟩
  have hKb {n j : ℕ} (h : n ≤ j) : K j ⊆ b n := fun y hy ↦ Or.inr (mem_iUnion₂.mpr ⟨j, h, hy⟩)
  refine ⟨b, ⟨fun n ↦ mem_insert _ _, fun n y hy ↦ ?_, fun m n hmn y hy ↦ ?_, fun n ↦ ?_,
    fun n y hy ↦ ?_, fun n y hy ↦ ?_⟩, fun D hD h1 h2 n ↦ ?_⟩
  · rcases hbK hy with rfl | ⟨j, hj, hy⟩
    · rw [dist_self]; positivity
    · exact (hK j y hy).trans_le (Nat.one_div_le_one_div hj)
  · rcases hbK hy with rfl | ⟨j, hj, hy⟩
    · exact mem_insert _ _
    · exact hKb (hmn.trans hj) hy
  · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    have hyx : y ≠ x := fun h ↦ hy (h ▸ mem_insert _ _)
    have hd : 0 < dist y x := dist_pos.mpr hyx
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hd)
    have h3 : Metric.ball y (dist y x / 2) ∈ 𝓝 y := Metric.ball_mem_nhds _ (half_pos hd)
    have h4 : ⋂ j ∈ Iio N, {z | n ≤ j → z ∉ K j} ∈ 𝓝 y := by
      refine (biInter_mem (finite_Iio N)).mpr fun j _ ↦ ?_
      by_cases hj : n ≤ j
      · have : {z | n ≤ j → z ∉ K j} = (K j)ᶜ := by ext z; simp [hj]
        rw [this]
        exact ((hB _ (hex j)).closed _).isOpen_compl.mem_nhds fun h ↦ hy (hKb hj h)
      · simp [hj]
    filter_upwards [h3, h4] with z hz3 hz4 hz
    rw [Metric.mem_ball] at hz3
    have t1 := dist_triangle y z x
    rw [dist_comm y z] at t1
    rcases hbK hz with rfl | ⟨j, hj, hz⟩
    · rw [dist_self] at t1; linarith
    · rcases lt_or_ge j N with h | h
      · exact mem_iInter₂.mp hz4 j h hj hz
      · have := (hK j z hz).trans_le (Nat.one_div_le_one_div h)
        linarith
  · rcases hbK hy with rfl | ⟨j, hj, hy⟩
    · exact hr _
    · exact ht _ _ _ ((hA' _).2.1 _ (heA j)).2 ((hB _ (hex j)).sees _ y hy)
  · rcases hbK hy with rfl | ⟨j, hj, hy⟩
    · exact Or.inl rfl
    · refine Or.inr ?_
      rcases (hB _ (hex j)).nbhd _ y hy with rfl | ⟨h, m, hm⟩
      · exact ⟨hex j, _, hKb hj⟩
      · exact ⟨htr _ _ _ h (hex j), m, hm.trans (hKb hj)⟩
  · have h3 : D ∈ range A := hA ▸ ⟨hD, h1, h2⟩
    obtain ⟨i, rfl⟩ := h3
    refine ⟨e (Nat.pair i n), ?_, hKb (Nat.right_le_pair i n) ((hB _ (hex _)).self_mem _)⟩
    have := heA (Nat.pair i n)
    rwa [Nat.unpair_pair] at this

private theorem countable_used {lt : ℝ → ℝ → Prop} (B : ℝ → ℕ → Set ℝ) {x : ℝ}
    (h : {y | lt y x}.Countable) : (Used lt B x).Countable :=
  ((countable_singleton _).union (countable_range _)).union
    (h.biUnion fun _ _ ↦ countable_range _)

include hr ht in
/-- Under the continuum hypothesis the neighbourhoods exist. -/
theorem exists_data (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : Nonempty (Data Sees) := by
  classical
  obtain ⟨lt, hlt, hord⟩ := Cardinal.exists_ord_eq ℝ
  have hcount (x : ℝ) : {y | lt y x}.Countable := by
    have h3 : #{y // lt y x} < 𝔠 := (Cardinal.card_typein_lt _ hord).trans_eq Cardinal.mk_real
    rw [hCH, ← Cardinal.succ_aleph0, Order.lt_succ_iff, Cardinal.mk_le_aleph0_iff] at h3
    exact h3
  obtain ⟨c, hc⟩ := exists_colour
  obtain ⟨en, hen⟩ : ∃ en : ℝ → Σ n : ℕ, ℕ → Fin n → ℝ, Function.Surjective en := by
    have : #(Σ n : ℕ, ℕ → Fin n → ℝ) ≤ #ℝ := by
      rw [Cardinal.mk_sigma, Cardinal.mk_real]
      refine (Cardinal.sum_le_sum _ (fun _ ↦ 𝔠) fun n ↦ ?_).trans ?_
      · rw [Cardinal.mk_arrow, Cardinal.mk_arrow]
        simp only [Cardinal.lift_id, Cardinal.mk_real, Cardinal.mk_nat, ← Cardinal.power_mul]
        refine (Cardinal.power_le_power_left Cardinal.continuum_ne_zero
          (Cardinal.mk_le_aleph0 (α := Fin n × ℕ)) |>.trans' (by simp)).trans_eq
            Cardinal.continuum_power_aleph0
      · simp
    have hne : Nonempty (Σ n : ℕ, ℕ → Fin n → ℝ) := ⟨⟨0, fun _ _ ↦ 0⟩⟩
    obtain ⟨f⟩ := this
    exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  let 𝒟 (x : ℝ) (B : ℝ → ℕ → Set ℝ) : Set (Set ℝ) :=
    ⋃ y ∈ {y | lt y x}, ⋃ r₀ : Fin (en y).1, (trace (en y).2 r₀) '' {W | ∀ r, W r ∈ Used lt B x}
  have h𝒟 (x : ℝ) (B : ℝ → ℕ → Set ℝ) : (𝒟 x B).Countable :=
    (hcount x).biUnion fun y _ ↦ countable_iUnion fun r₀ ↦
      (countable_pi fun _ ↦ countable_used B (hcount x)).image _
  let tr (x : ℝ) (B : ℝ → ℕ → Set ℝ) : ℝ → ℕ → Set ℝ := fun y ↦ if lt y x then B y else fun _ ↦ ∅
  let P (x : ℝ) (B : ℝ → ℕ → Set ℝ) (b : ℕ → Set ℝ) : Prop :=
    Good Sees lt c B x b ∧ ∀ D ∈ 𝒟 x B, (∀ v ∈ D, lt v x ∧ Sees (c x) (c v)) →
      x ∈ closure D → ∀ n, ∃ v ∈ D, v ∈ b n
  let G (x : ℝ) (B : ℝ → ℕ → Set ℝ) : ℕ → Set ℝ := Classical.epsilon (P x B)
  let B : ℝ → ℕ → Set ℝ := hlt.wf.fix fun x rec ↦
    G x fun y ↦ if h : lt y x then rec y h else fun _ ↦ ∅
  have hBeq (x : ℝ) : B x = G x (tr x B) := by
    change hlt.wf.fix _ x = _
    rw [WellFounded.fix_eq]
    rfl
  have hGood {x y : ℝ} (h : ∀ z, lt z y → tr x B z = B z) (b : ℕ → Set ℝ) :
      Good Sees lt c B y b ↔ Good Sees lt c (tr x B) y b := by
    constructor
    · refine fun g ↦ ⟨g.self_mem, g.dist_lt, g.anti, g.closed, g.sees, fun n z hz ↦ ?_⟩
      rcases g.nbhd n z hz with h' | ⟨h1, m, h2⟩
      · exact Or.inl h'
      · exact Or.inr ⟨h1, m, by rwa [h z h1]⟩
    · refine fun g ↦ ⟨g.self_mem, g.dist_lt, g.anti, g.closed, g.sees, fun n z hz ↦ ?_⟩
      rcases g.nbhd n z hz with h' | ⟨h1, m, h2⟩
      · exact Or.inl h'
      · exact Or.inr ⟨h1, m, by rwa [h z h1] at h2⟩
  have htr {x y : ℝ} (h : lt y x) : tr x B y = B y := ite_eq_left h
  have hP (x : ℝ) : P x (tr x B) (B x) := by
    induction x using hlt.wf.induction with
    | h x ih =>
      have h1 : ∀ y, lt y x → Good Sees lt c (tr x B) y (tr x B y) := fun y hy ↦ by
        rw [htr hy, ← hGood fun z hz ↦ htr (IsTrans.trans _ _ _ hz hy)]
        exact (hGood (fun z hz ↦ htr hz) _).mpr (ih y hy).1
      rw [hBeq x]
      exact Classical.epsilon_spec (exists_step hr ht hlt c (tr x B) x h1 _ (h𝒟 x (tr x B)))
  have hg (x : ℝ) : Good Sees lt c B x (B x) := (hGood (fun z hz ↦ htr hz) _).mpr (hP x).1
  refine ⟨⟨lt, hlt, hcount, c, hc, en, hen, B, fun x ↦ (hg x).self_mem, fun x ↦ (hg x).dist_lt,
    fun x ↦ (hg x).anti, fun x ↦ (hg x).closed, fun x ↦ (hg x).sees, fun x n y hy ↦ ?_,
    fun x y hyx r₀ W hW h1 h2 ↦ ?_⟩⟩
  · rcases (hg x).nbhd n y hy with rfl | ⟨-, h⟩
    · exact ⟨n, le_rfl⟩
    · exact h
  · refine (hP x).2 _ ?_ h1 h2
    refine mem_iUnion₂.mpr ⟨y, hyx, mem_iUnion.mpr ⟨r₀, W, fun r ↦ ?_, rfl⟩⟩
    have : Used lt (tr x B) x = Used lt B x := by
      refine congrArg _ (iUnion₂_congr fun z hz ↦ ?_)
      rw [htr hz]
    rw [this]
    exact hW r

end TopologyByExample.OpenProblems.Resolved.CHLine
