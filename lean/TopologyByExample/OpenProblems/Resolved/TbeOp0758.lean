/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.Collectionwise

/-!
# A metacompact normal nonmetrizable Moore space from any normal nonmetrizable Moore space

Let `X` be a normal nonmetrizable Moore space. By Bing's criterion it has a discrete family of
closed sets `F i` with no pairwise disjoint open expansion. Refine each level of a development of
`X` to a σ-discrete closed cover. A *branch* is a label `i` together with a sequence of pieces of
these refinements (the `n`-th from the `n`-th level) which, with `F i`, have a common point.

The new space consists of the branches and of isolated points. An isolated point records two
branches with different labels, whose first `k` pieces come from the same discrete families, and
whose first `k` open cover members (cut down by neighbourhoods `W i` of the `F i`) still meet.
A basic neighbourhood of a branch consists of the branches with the same first `k` pieces and the
isolated points which remember one of these prefixes.

This space is a Moore space, and the basic sets selected by an open cover are either disjoint on
branches or equal, which gives metacompactness. Normality follows from normality of `X`, since
there are only finitely many histories of each length to separate at once. A disjoint open
expansion of the label classes of branches would give one of the `F i`, using that there are only
countably many histories of family indices; hence the space is not metrizable.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0758

/-- A development of a space together with a discrete closed family and separating open sets. -/
structure Data (X : Type) [TopologicalSpace X] where
  /-- The levels of the development. -/
  G : ℕ → Set (Set X)
  isOpen_G : ∀ n, ∀ U ∈ G n, IsOpen U
  cover_G : ∀ n, ⋃₀ G n = univ
  base_G : ∀ x U, IsOpen U → x ∈ U → ∃ n, starPoint x (G n) ⊆ U
  /-- The index type of the discrete family. -/
  I : Type
  /-- The discrete family. -/
  F : I → Set X
  isClosed_F : ∀ i, IsClosed (F i)
  disc_F : ∀ x, ∃ N, IsOpen N ∧ x ∈ N ∧ ∀ i j, (N ∩ F i).Nonempty → (N ∩ F j).Nonempty → i = j
  /-- Open neighbourhoods of the members of the family. -/
  W : I → Set X
  isOpen_W : ∀ i, IsOpen (W i)
  F_subset : ∀ i, F i ⊆ W i
  disjoint_W : ∀ i j, i ≠ j → Disjoint (closure (W i)) (F j)

variable {X : Type} [TopologicalSpace X]

namespace Data

variable (A : Data X)

/-- The pieces of the σ-discrete closed refinement of the `n`-th level. -/
def piece (n m : ℕ) (a : Set X) : Set X :=
  {x | a ∈ A.G n ∧ starPoint x (A.G m) ⊆ a ∧ ∀ b ∈ A.G n, WellOrderingRel b a → x ∉ b}

theorem mem_star_self (x : X) (m : ℕ) : x ∈ starPoint x (A.G m) := by
  obtain ⟨g, hg, hx⟩ := mem_sUnion.1 ((A.cover_G m).symm ▸ mem_univ x)
  exact mem_sUnion.2 ⟨g, ⟨hg, hx⟩, hx⟩

theorem piece_subset (n m : ℕ) (a : Set X) : A.piece n m a ⊆ a :=
  fun x hx => hx.2.1 (A.mem_star_self x m)

theorem isClosed_piece (n m : ℕ) (a : Set X) : IsClosed (A.piece n m a) := by
  by_cases ha : a ∈ A.G n
  swap
  · have h : A.piece n m a = ∅ := eq_empty_of_forall_notMem fun x hx => ha hx.1
    rw [h]
    exact isClosed_empty
  have h1 : IsClosed {x | starPoint x (A.G m) ⊆ a} := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨y, hy, hya⟩ := not_subset.1 hx
    obtain ⟨g, ⟨hg, hxg⟩, hyg⟩ := mem_sUnion.1 hy
    refine ⟨g, fun z hz h => hya (h ?_), A.isOpen_G m g hg, hxg⟩
    exact mem_sUnion.2 ⟨g, ⟨hg, hz⟩, hyg⟩
  have h2 : IsClosed (⋂ b ∈ {b | b ∈ A.G n ∧ WellOrderingRel b a}, bᶜ) :=
    isClosed_biInter fun b hb => (A.isOpen_G n b hb.1).isClosed_compl
  convert h1.inter h2 using 1
  ext x
  simp only [piece, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_compl_iff, and_imp]
  exact ⟨fun h => h.2, fun h => ⟨ha, h⟩⟩

theorem exists_piece (x : X) (n : ℕ) : ∃ p : ℕ × Set X, x ∈ A.piece n p.1 p.2 := by
  have hne : {a | a ∈ A.G n ∧ x ∈ a}.Nonempty := mem_sUnion.1 ((A.cover_G n).symm ▸ mem_univ x)
  obtain ⟨a, ⟨ha, hxa⟩, hmin⟩ :=
    (inferInstance : IsWellOrder (Set X) WellOrderingRel).wf.has_min _ hne
  obtain ⟨m, hm⟩ := A.base_G x a (A.isOpen_G n a ha) hxa
  exact ⟨(m, a), ha, hm, fun b hb hr hxb => hmin b ⟨hb, hxb⟩ hr⟩

theorem disc_piece (x : X) (n m : ℕ) : ∃ N, IsOpen N ∧ x ∈ N ∧
    ∀ a a', (N ∩ A.piece n m a).Nonempty → (N ∩ A.piece n m a').Nonempty → a = a' := by
  obtain ⟨g, hg, hx⟩ := mem_sUnion.1 ((A.cover_G m).symm ▸ mem_univ x)
  refine ⟨g, A.isOpen_G m g hg, hx, ?_⟩
  rintro a a' ⟨y, hyg, hy⟩ ⟨z, hzg, hz⟩
  have h1 : g ⊆ a := fun w hw => hy.2.1 (mem_sUnion.2 ⟨g, ⟨hg, hyg⟩, hw⟩)
  have h2 : g ⊆ a' := fun w hw => hz.2.1 (mem_sUnion.2 ⟨g, ⟨hg, hzg⟩, hw⟩)
  rcases trichotomous_of (WellOrderingRel : Set X → Set X → Prop) a a' with h | h | h
  · exact absurd (h1 hzg) (hz.2.2 a hy.1 h)
  · exact h
  · exact absurd (h2 hyg) (hy.2.2 a' hz.1 h)

/-- A label together with compatible pieces at every level. -/
def Branch : Type :=
  {p : A.I × (ℕ → ℕ × Set X) //
    ∃ x, x ∈ A.F p.1 ∧ ∀ n, x ∈ A.piece n (p.2 n).1 (p.2 n).2}

variable {A}

/-- The label of a branch. -/
def Branch.label (b : A.Branch) : A.I := b.val.1

/-- The pieces chosen by a branch. -/
def Branch.code (b : A.Branch) (n : ℕ) : ℕ × Set X := b.val.2 n

/-- A witness of a branch. -/
def Branch.point (b : A.Branch) : X := Classical.choose b.property

theorem Branch.point_mem_F (b : A.Branch) : b.point ∈ A.F b.label :=
  (Classical.choose_spec b.property).1

theorem Branch.point_mem_piece (b : A.Branch) (n : ℕ) :
    b.point ∈ A.piece n (b.code n).1 (b.code n).2 :=
  (Classical.choose_spec b.property).2 n

/-- The open set attached to a prefix of a branch. -/
def V (b : A.Branch) (k : ℕ) : Set X := A.W b.label ∩ ⋂ n ∈ Iio k, (b.code n).2

/-- The closed core attached to a prefix of a branch. -/
def C (b : A.Branch) (k : ℕ) : Set X :=
  A.F b.label ∩ ⋂ n ∈ Iio k, A.piece n (b.code n).1 (b.code n).2

/-- The history of family indices of a prefix. -/
def mv (b : A.Branch) (k : ℕ) : List ℕ := (List.range k).map fun n => (b.code n).1

theorem mv_eq_iff {b c : A.Branch} {k : ℕ} :
    mv b k = mv c k ↔ ∀ n < k, (b.code n).1 = (c.code n).1 := by
  simp [mv, List.map_inj_left]

theorem isOpen_V (b : A.Branch) (k : ℕ) : IsOpen (V b k) :=
  (A.isOpen_W _).inter <| (finite_Iio k).isOpen_biInter fun n _ =>
    A.isOpen_G n _ (b.point_mem_piece n).1

theorem isClosed_C (b : A.Branch) (k : ℕ) : IsClosed (C b k) :=
  (A.isClosed_F _).inter <| isClosed_biInter fun _ _ => A.isClosed_piece _ _ _

theorem V_anti (b : A.Branch) {k l : ℕ} (h : k ≤ l) : V b l ⊆ V b k :=
  inter_subset_inter_right _ <|
    biInter_subset_biInter_left fun _ hn => lt_of_lt_of_le (mem_Iio.1 hn) h

theorem C_subset_V (b : A.Branch) (k : ℕ) : C b k ⊆ V b k :=
  inter_subset_inter (A.F_subset _) <| iInter₂_mono fun _ _ => A.piece_subset _ _ _

theorem point_mem_C (b : A.Branch) (k : ℕ) : b.point ∈ C b k :=
  ⟨b.point_mem_F, mem_iInter₂.2 fun n _ => b.point_mem_piece n⟩

theorem point_mem_V (b : A.Branch) (k : ℕ) : b.point ∈ V b k :=
  C_subset_V b k (point_mem_C b k)

theorem exists_V_subset (b : A.Branch) {U : Set X} (hU : IsOpen U) (hb : b.point ∈ U) :
    ∃ k, V b k ⊆ U := by
  obtain ⟨n, hn⟩ := A.base_G _ U hU hb
  refine ⟨n + 1, fun y hy => hn (mem_sUnion.2 ⟨(b.code n).2, ?_, ?_⟩)⟩
  · exact ⟨(b.point_mem_piece n).1, A.piece_subset _ _ _ (b.point_mem_piece n)⟩
  · exact mem_iInter₂.1 hy.2 n (mem_Iio.2 n.lt_succ_self)

/-- Two branches have the same prefix of length `k`. -/
def Agree (b c : A.Branch) (k : ℕ) : Prop := b.label = c.label ∧ ∀ n < k, b.code n = c.code n

theorem Agree.refl (b : A.Branch) (k : ℕ) : Agree b b k := ⟨rfl, fun _ _ => rfl⟩

theorem Agree.symm {b c : A.Branch} {k : ℕ} (h : Agree b c k) : Agree c b k :=
  ⟨h.1.symm, fun n hn => (h.2 n hn).symm⟩

theorem Agree.trans {b c d : A.Branch} {k : ℕ} (h : Agree b c k) (h' : Agree c d k) :
    Agree b d k :=
  ⟨h.1.trans h'.1, fun n hn => (h.2 n hn).trans (h'.2 n hn)⟩

theorem Agree.mono {b c : A.Branch} {k l : ℕ} (h : Agree b c l) (hkl : k ≤ l) : Agree b c k :=
  ⟨h.1, fun n hn => h.2 n (lt_of_lt_of_le hn hkl)⟩

theorem Agree.V_eq {b c : A.Branch} {k : ℕ} (h : Agree b c k) : V b k = V c k := by
  unfold V
  rw [h.1]
  congr 1
  exact iInter₂_congr fun n hn => by rw [h.2 n hn]

theorem Agree.C_eq {b c : A.Branch} {k : ℕ} (h : Agree b c k) : C b k = C c k := by
  unfold C
  rw [h.1]
  congr 1
  exact iInter₂_congr fun n hn => by rw [h.2 n hn]

theorem Agree.mv_eq {b c : A.Branch} {k : ℕ} (h : Agree b c k) : mv b k = mv c k :=
  mv_eq_iff.2 fun n hn => by rw [h.2 n hn]

/-- Cores with a fixed history of family indices form a discrete family. -/
theorem disc_C (A : Data X) (d : List ℕ) (x : X) : ∃ N, IsOpen N ∧ x ∈ N ∧
    ∀ b c : A.Branch, mv b d.length = d → mv c d.length = d →
      (N ∩ C b d.length).Nonempty → (N ∩ C c d.length).Nonempty → Agree b c d.length := by
  obtain ⟨N, hNo, hxN, hN⟩ := A.disc_F x
  choose M hMo hxM hM using fun n : ℕ => A.disc_piece x n (d.getD n 0)
  refine ⟨N ∩ ⋂ n ∈ Iio d.length, M n,
    hNo.inter ((finite_Iio _).isOpen_biInter fun n _ => hMo n),
    ⟨hxN, mem_iInter₂.2 fun n _ => hxM n⟩, ?_⟩
  rintro b c hb hc ⟨y, ⟨hyN, hyM⟩, hy⟩ ⟨z, ⟨hzN, hzM⟩, hz⟩
  refine ⟨hN _ _ ⟨y, hyN, hy.1⟩ ⟨z, hzN, hz.1⟩, fun n hn => ?_⟩
  have key : ∀ e : A.Branch, mv e d.length = d → (e.code n).1 = d.getD n 0 := by
    intro e he
    have h := congrArg (fun l : List ℕ => l.getD n 0) he
    simpa [mv, List.getD_eq_getElem?_getD, hn] using h
  have h1 := mem_iInter₂.1 hy.2 n hn
  have h2 := mem_iInter₂.1 hz.2 n hn
  rw [key b hb] at h1
  rw [key c hc] at h2
  have := hM n _ _ ⟨y, mem_iInter₂.1 hyM n hn, h1⟩ ⟨z, mem_iInter₂.1 hzM n hn, h2⟩
  exact Prod.ext ((key b hb).trans (key c hc).symm) this

/-- Any union of cores with a fixed history of family indices is closed. -/
theorem isClosed_iUnion_C (A : Data X) (d : List ℕ) (T : Set A.Branch)
    (hT : ∀ b ∈ T, mv b d.length = d) : IsClosed (⋃ b ∈ T, C b d.length) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨N, hNo, hxN, hN⟩ := disc_C A d x
  by_cases h : ∃ b ∈ T, (N ∩ C b d.length).Nonempty
  · obtain ⟨b, hb, hne⟩ := h
    refine ⟨N \ C b d.length, ?_, hNo.sdiff (isClosed_C _ _),
      hxN, fun hxb => hx (mem_biUnion hb hxb)⟩
    rintro y ⟨hyN, hyb⟩ hy
    obtain ⟨c, hc, hyc⟩ := mem_iUnion₂.1 hy
    have := hN b c (hT b hb) (hT c hc) hne ⟨y, hyN, hyc⟩
    exact hyb (this.C_eq ▸ hyc)
  · refine ⟨N, fun y hyN hy => ?_, hNo, hxN⟩
    obtain ⟨c, hc, hyc⟩ := mem_iUnion₂.1 hy
    exact h ⟨c, hc, y, hyN, hyc⟩

/-- The conditions for an isolated point. -/
def IsEdge (q : (Bool → A.Branch) × ℕ) : Prop :=
  (q.1 false).label ≠ (q.1 true).label ∧ mv (q.1 false) q.2 = mv (q.1 true) q.2 ∧
    (V (q.1 false) q.2 ∩ V (q.1 true) q.2).Nonempty

/-- The new space: branches and isolated points. -/
def Space (A : Data X) : Type := A.Branch ⊕ {q : (Bool → A.Branch) × ℕ // IsEdge q}

/-- The point of the new space given by a branch. -/
def br (b : A.Branch) : Space A := Sum.inl b

/-- The isolated point given by an edge. -/
def iso (q : {q : (Bool → A.Branch) × ℕ // IsEdge q}) : Space A := Sum.inr q

theorem space_cases (y : Space A) : (∃ b, y = br b) ∨ ∃ q, y = iso q := by
  rcases y with b | q
  exacts [Or.inl ⟨b, rfl⟩, Or.inr ⟨q, rfl⟩]

theorem br_injective : Function.Injective (br : A.Branch → Space A) := fun _ _ h => Sum.inl.inj h

theorem iso_ne_br (q : {q : (Bool → A.Branch) × ℕ // IsEdge q}) (b : A.Branch) : iso q ≠ br b :=
  Sum.inr_ne_inl

theorem edge_ne (q : {q : (Bool → A.Branch) × ℕ // IsEdge q}) {e e' : Bool} (h : e ≠ e') :
    (q.val.1 e).label ≠ (q.val.1 e').label ∧ mv (q.val.1 e) q.val.2 = mv (q.val.1 e') q.val.2 ∧
      (V (q.val.1 e) q.val.2 ∩ V (q.val.1 e') q.val.2).Nonempty := by
  obtain ⟨h1, h2, h3⟩ := q.property
  cases e <;> cases e'
  · exact absurd rfl h
  · exact ⟨h1, h2, h3⟩
  · exact ⟨h1.symm, h2.symm, inter_comm (V (q.val.1 false) q.val.2) _ ▸ h3⟩
  · exact absurd rfl h

/-- The basic neighbourhoods of branches. -/
def P (b : A.Branch) (k : ℕ) : Set (Space A) :=
  {y | Sum.elim (fun c => Agree b c k)
    (fun q => k ≤ q.val.2 ∧ ∃ e, Agree b (q.val.1 e) k) y}

theorem br_mem_P {b c : A.Branch} {k : ℕ} : br c ∈ P b k ↔ Agree b c k := Iff.rfl

theorem iso_mem_P {b : A.Branch} {k : ℕ} {q : {q : (Bool → A.Branch) × ℕ // IsEdge q}} :
    iso q ∈ P b k ↔ k ≤ q.val.2 ∧ ∃ e, Agree b (q.val.1 e) k := Iff.rfl

theorem self_mem_P (b : A.Branch) (k : ℕ) : br b ∈ P b k := Agree.refl b k

theorem P_anti (b : A.Branch) {k l : ℕ} (h : k ≤ l) : P b l ⊆ P b k := by
  intro y hy
  rcases space_cases y with ⟨c, rfl⟩ | ⟨q, rfl⟩
  · exact Agree.mono hy h
  · obtain ⟨hl, e, he⟩ := iso_mem_P.1 hy
    exact iso_mem_P.2 ⟨h.trans hl, e, he.mono h⟩

theorem P_eq {b c : A.Branch} {k : ℕ} (h : Agree b c k) : P b k = P c k := by
  ext y
  rcases space_cases y with ⟨d, rfl⟩ | ⟨q, rfl⟩
  · exact ⟨fun hd => h.symm.trans hd, fun hd => h.trans hd⟩
  · exact and_congr_right fun _ => exists_congr fun e =>
      ⟨fun he => h.symm.trans he, fun he => h.trans he⟩

instance : TopologicalSpace (Space A) where
  IsOpen S := ∀ b, br b ∈ S → ∃ k, P b k ⊆ S
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter S T hS hT b hb := by
    obtain ⟨k, hk⟩ := hS b hb.1
    obtain ⟨l, hl⟩ := hT b hb.2
    exact ⟨max k l, subset_inter ((P_anti b (le_max_left _ _)).trans hk)
      ((P_anti b (le_max_right _ _)).trans hl)⟩
  isOpen_sUnion S h b := by
    rintro ⟨s, hs, hbs⟩
    obtain ⟨k, hk⟩ := h s hs b hbs
    exact ⟨k, hk.trans (subset_sUnion_of_mem hs)⟩

theorem isOpen_space {S : Set (Space A)} : IsOpen S ↔ ∀ b, br b ∈ S → ∃ k, P b k ⊆ S := Iff.rfl

theorem isOpen_P (b : A.Branch) (k : ℕ) : IsOpen (P b k) :=
  isOpen_space.2 fun _ hc => ⟨k, (P_eq (br_mem_P.1 hc)).ge⟩

theorem isOpen_iso (q : {q : (Bool → A.Branch) × ℕ // IsEdge q}) :
    IsOpen ({iso q} : Set (Space A)) :=
  isOpen_space.2 fun b hb => absurd hb.symm (iso_ne_br q b)

theorem isClosed_P (b : A.Branch) (k : ℕ) : IsClosed (P b k) := by
  rw [← isOpen_compl_iff, isOpen_space]
  intro c hc
  by_cases hl : c.label = b.label
  · refine ⟨k, fun y hy hy' => hc (br_mem_P.2 ?_)⟩
    rcases space_cases y with ⟨d, rfl⟩ | ⟨q, rfl⟩
    · exact Agree.trans hy' (Agree.symm hy)
    · obtain ⟨_, e, he⟩ := iso_mem_P.1 hy
      obtain ⟨_, e', he'⟩ := iso_mem_P.1 hy'
      by_cases hee : e = e'
      · subst hee
        exact he'.trans he.symm
      · exact absurd (he.1.symm.trans (hl.trans he'.1)) (edge_ne q hee).1
  · have hx : c.point ∈ (closure (A.W b.label))ᶜ := fun h =>
      disjoint_left.1 (A.disjoint_W _ _ (Ne.symm hl)) h c.point_mem_F
    obtain ⟨l, hl'⟩ := exists_V_subset c isClosed_closure.isOpen_compl hx
    refine ⟨max l k, fun y hy hy' => ?_⟩
    rcases space_cases y with ⟨d, rfl⟩ | ⟨q, rfl⟩
    · exact hl ((br_mem_P.1 hy).1.trans (br_mem_P.1 hy').1.symm)
    · obtain ⟨hd, e, he⟩ := iso_mem_P.1 hy
      obtain ⟨_, e', he'⟩ := iso_mem_P.1 hy'
      by_cases hee : e = e'
      · subst hee
        exact hl (he.1.trans he'.1.symm)
      · obtain ⟨z, hz, hz'⟩ := (edge_ne q hee).2.2
        have h1 : z ∈ V c l := by
          have := V_anti _ hd hz
          rw [← he.V_eq] at this
          exact V_anti c (le_max_left _ _) this
        have h2 : z ∈ V b k := by
          have := V_anti _ ((le_max_right l k).trans hd) hz'
          rwa [← he'.V_eq] at this
        exact hl' h1 (subset_closure h2.1)

instance : T1Space (Space A) := by
  refine ⟨fun y => ?_⟩
  rw [← isOpen_compl_iff, isOpen_space]
  intro b hb
  rcases space_cases y with ⟨c, rfl⟩ | ⟨q, rfl⟩
  · have hne : ∃ k, ¬ Agree b c k := by
      by_contra! h
      refine hb (congrArg br (Subtype.ext (Prod.ext (h 0).1 (funext fun n => ?_))))
      exact (h (n + 1)).2 n n.lt_succ_self
    obtain ⟨k, hk⟩ := hne
    exact ⟨k, fun z hz h => hk (br_mem_P.1 ((mem_singleton_iff.1 h) ▸ hz))⟩
  · refine ⟨q.val.2 + 1, fun z hz h => ?_⟩
    rw [mem_singleton_iff] at h
    subst h
    exact Nat.not_succ_le_self _ (iso_mem_P.1 hz).1

theorem regular_space (A : Data X) : RegularSpace (Space A) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun y s hs => ?_
  obtain ⟨U, hUs, hUo, hyU⟩ := mem_nhds_iff.1 hs
  rcases space_cases y with ⟨b, rfl⟩ | ⟨q, rfl⟩
  · obtain ⟨k, hk⟩ := isOpen_space.1 hUo b hyU
    exact ⟨P b k, (isOpen_P b k).mem_nhds (self_mem_P b k), isClosed_P b k, hk.trans hUs⟩
  · exact ⟨{iso q}, (isOpen_iso q).mem_nhds rfl, isClosed_singleton,
      singleton_subset_iff.2 (mem_of_mem_nhds hs)⟩

theorem moore (A : Data X) : IsMooreSpace (Space A) := by
  refine ⟨regular_space A, inferInstance,
    fun k => range (fun b : A.Branch => P b k) ∪
      range (fun q : {q : (Bool → A.Branch) × ℕ // IsEdge q} => ({iso q} : Set (Space A))),
    fun k => ⟨?_, ?_⟩, fun y U hU hy => ?_⟩
  · rintro _ (⟨b, rfl⟩ | ⟨q, rfl⟩)
    exacts [isOpen_P b k, isOpen_iso q]
  · refine eq_univ_of_forall fun y => ?_
    rcases space_cases y with ⟨b, rfl⟩ | ⟨q, rfl⟩
    · exact mem_sUnion.2 ⟨P b k, Or.inl ⟨b, rfl⟩, self_mem_P b k⟩
    · exact mem_sUnion.2 ⟨{iso q}, Or.inr ⟨q, rfl⟩, rfl⟩
  · rcases space_cases y with ⟨b, rfl⟩ | ⟨q, rfl⟩
    · obtain ⟨k, hk⟩ := isOpen_space.1 hU b hy
      refine ⟨k, sUnion_subset ?_⟩
      rintro _ ⟨⟨c, rfl⟩ | ⟨q, rfl⟩, hb⟩
      · exact (P_eq (br_mem_P.1 hb)).le.trans hk
      · exact absurd (mem_singleton_iff.1 hb).symm (iso_ne_br q b)
    · refine ⟨q.val.2 + 1, sUnion_subset ?_⟩
      rintro _ ⟨⟨c, rfl⟩ | ⟨q', rfl⟩, hq⟩
      · exact absurd (iso_mem_P.1 hq).1 (Nat.not_succ_le_self _)
      · rw [mem_singleton_iff] at hq
        dsimp only
        rw [← hq]
        exact singleton_subset_iff.2 hy

theorem metacompact (A : Data X) : MetacompactSpace (Space A) := by
  classical
  refine ⟨fun 𝒰 ho hc => ?_⟩
  have h : ∀ b : A.Branch, ∃ k, ∃ u ∈ 𝒰, P b k ⊆ u := by
    intro b
    obtain ⟨u, hu, hb⟩ := mem_sUnion.1 (hc.symm ▸ mem_univ (br b))
    obtain ⟨k, hk⟩ := isOpen_space.1 (ho u hu) b hb
    exact ⟨k, u, hu, hk⟩
  let κ b := Nat.find (h b)
  have hle : ∀ b c, Agree b c (κ b) → κ c ≤ κ b := by
    intro b c hbc
    refine Nat.find_min' (h c) ?_
    rw [← P_eq hbc]
    exact Nat.find_spec (h b)
  have hsel : ∀ b c, Agree b c (κ b) → P b (κ b) = P c (κ c) := by
    intro b c hbc
    have h1 := hle b c hbc
    have h2 : κ b ≤ κ c := hle c b (hbc.symm.mono h1)
    rw [le_antisymm h1 h2]
    exact P_eq (le_antisymm h1 h2 ▸ hbc)
  let S : Set (Set (Space A)) := range fun b => P b (κ b)
  let T : Set (Set (Space A)) := {s | ∃ q, iso q ∉ ⋃₀ S ∧ s = {iso q}}
  refine ⟨S ∪ T, ?_, ?_, fun y => ?_, ?_⟩
  · rintro v (⟨b, rfl⟩ | ⟨q, _, rfl⟩)
    exacts [isOpen_P _ _, isOpen_iso q]
  · refine eq_univ_of_forall fun y => ?_
    rcases space_cases y with ⟨b, rfl⟩ | ⟨q, rfl⟩
    · exact mem_sUnion.2 ⟨_, Or.inl ⟨b, rfl⟩, self_mem_P _ _⟩
    · by_cases hq : iso q ∈ ⋃₀ S
      · obtain ⟨s, hs, hqs⟩ := mem_sUnion.1 hq
        exact mem_sUnion.2 ⟨s, Or.inl hs, hqs⟩
      · exact mem_sUnion.2 ⟨{iso q}, Or.inr ⟨q, hq, rfl⟩, rfl⟩
  · suffices hfin : {v | v ∈ S ∪ T ∧ y ∈ v}.Finite by
      exact (hfin.preimage (f := Subtype.val) Subtype.val_injective.injOn).subset
        fun v hv => ⟨v.property, hv⟩
    rcases space_cases y with ⟨c, rfl⟩ | ⟨q, rfl⟩
    · refine (finite_singleton (P c (κ c))).subset ?_
      rintro v ⟨⟨b, rfl⟩ | ⟨q, _, rfl⟩, hv⟩
      · exact hsel b c (br_mem_P.1 hv)
      · exact absurd (mem_singleton_iff.1 hv).symm (iso_ne_br q c)
    · refine (((finite_singleton (P (q.val.1 false) (κ (q.val.1 false)))).insert
        (P (q.val.1 true) (κ (q.val.1 true)))).insert {iso q}).subset ?_
      rintro v ⟨⟨b, rfl⟩ | ⟨q', _, rfl⟩, hv⟩
      · obtain ⟨_, e, he⟩ := iso_mem_P.1 hv
        cases e
        · exact Or.inr (Or.inr (hsel b _ he))
        · exact Or.inr (Or.inl (hsel b _ he))
      · exact Or.inl (by rw [mem_singleton_iff.1 hv])
  · rintro v (⟨b, rfl⟩ | ⟨q, _, rfl⟩)
    · exact Nat.find_spec (h b)
    · obtain ⟨u, hu, hq⟩ := mem_sUnion.1 (hc.symm ▸ mem_univ (iso q))
      exact ⟨u, hu, singleton_subset_iff.2 hq⟩

theorem normal [NormalSpace X] (A : Data X) : NormalSpace (Space A) := by
  classical
  refine ⟨fun S T hS hT hST => ?_⟩
  let Z : Bool → Set (Space A) := fun c => bif c then T else S
  have hZ : ∀ c, IsClosed (Z c) := by
    rintro (_ | _)
    exacts [hS, hT]
  -- the first level at which a branch is decided
  have hdec : ∀ b : A.Branch, ∃ k, ∃ c, Disjoint (P b k) (Z c) := by
    intro b
    have : ∃ c, br b ∉ Z c := by
      by_cases h : br b ∈ S
      · exact ⟨true, disjoint_left.1 hST h⟩
      · exact ⟨false, h⟩
    obtain ⟨c, hc⟩ := this
    obtain ⟨k, hk⟩ := isOpen_space.1 (hZ c).isOpen_compl b hc
    exact ⟨k, c, disjoint_left.2 hk⟩
  let l b := Nat.find (hdec b)
  let col (b : A.Branch) : Bool := if Disjoint (P b (l b)) (Z true) then false else true
  have hcol : ∀ b, Disjoint (P b (l b)) (Z (!col b)) := by
    intro b
    by_cases h : Disjoint (P b (l b)) (Z true)
    · have : col b = false := ite_eq_left h
      rwa [this]
    · have : col b = true := ite_eq_right h
      rw [this]
      obtain ⟨c, hc⟩ := Nat.find_spec (hdec b)
      cases c
      · exact hc
      · exact absurd hc h
  have hcolA : ∀ b c, br b ∈ Z c → col b = c := by
    intro b c h
    have h' : (!col b) ≠ c := fun e =>
      disjoint_left.1 (hcol b) (self_mem_P b (l b)) (e ▸ h)
    revert h'
    cases col b <;> cases c <;> simp
  let st (b : A.Branch) (k : ℕ) : Option Bool := if l b ≤ k then some (col b) else none
  have hagree : ∀ b c : A.Branch, Agree b c (l b) → l c = l b ∧ col c = col b := by
    intro b c h
    have h1 : l c ≤ l b := by
      refine Nat.find_min' (hdec c) ?_
      rw [← P_eq h]
      exact Nat.find_spec (hdec b)
    have h2 : l b ≤ l c := by
      refine Nat.find_min' (hdec b) ?_
      rw [P_eq (h.mono h1)]
      exact Nat.find_spec (hdec c)
    have h3 : l c = l b := le_antisymm h1 h2
    refine ⟨h3, ?_⟩
    have h4 : P c (l c) = P b (l b) := by rw [h3, P_eq h]
    simp only [col, h4]
  have hst : ∀ b c : A.Branch, ∀ k, Agree b c k → st b k = st c k := by
    intro b c k h
    by_cases hb : l b ≤ k
    · obtain ⟨h1, h2⟩ := hagree b c (h.mono hb)
      simp only [st, h1, h2]
    · by_cases hc : l c ≤ k
      · obtain ⟨h1, _⟩ := hagree c b (h.symm.mono hc)
        exact absurd (h1 ▸ hc) hb
      · simp only [st, ite_eq_right hb, ite_eq_right hc]
  -- separate the cores of each history according to the status
  let E (d : List ℕ) (σ : Option Bool) : Set X :=
    ⋃ b ∈ {b : A.Branch | mv b d.length = d ∧ st b d.length = σ}, C b d.length
  have hE : ∀ d σ, IsClosed (E d σ) := fun d σ => isClosed_iUnion_C A d _ fun _ h => h.1
  have hEd : ∀ d σ τ, σ ≠ τ → Disjoint (E d σ) (E d τ) := by
    intro d σ τ hne
    rw [disjoint_left]
    intro x hx hx'
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 hx
    obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.1 hx'
    obtain ⟨N, _, hxN, hN⟩ := disc_C A d x
    have := hN b c hb.1 hc.1 ⟨x, hxN, hxb⟩ ⟨x, hxN, hxc⟩
    exact hne (hb.2.symm.trans ((hst _ _ _ this).trans hc.2))
  have hsep : ∀ d : List ℕ, ∃ O : Option Bool → Set X, (∀ σ, IsOpen (O σ)) ∧
      (∀ σ, E d σ ⊆ O σ) ∧ ∀ σ τ, σ ≠ τ → Disjoint (O σ) (O τ) := by
    intro d
    have hp : ∀ σ τ : Option Bool, ∃ M N : Set X, IsOpen M ∧ IsOpen N ∧
        (σ ≠ τ → E d σ ⊆ M ∧ E d τ ⊆ N ∧ Disjoint M N) := by
      intro σ τ
      by_cases h : σ = τ
      · exact ⟨univ, univ, isOpen_univ, isOpen_univ, fun h' => absurd h h'⟩
      · obtain ⟨M, N, hM, hN, h1, h2, h3⟩ := normal_separation (hE d σ) (hE d τ) (hEd d σ τ h)
        exact ⟨M, N, hM, hN, fun _ => ⟨h1, h2, h3⟩⟩
    choose M N hM hN hMN using hp
    refine ⟨fun σ => ⋂ τ, ⋂ _ : τ ≠ σ, M σ τ ∩ N τ σ, fun σ => ?_, fun σ => ?_, fun σ τ h => ?_⟩
    · exact isOpen_iInter_of_finite fun τ =>
        isOpen_iInter_of_finite fun _ => (hM _ _).inter (hN _ _)
    · exact subset_iInter₂ fun τ h =>
        subset_inter (hMN σ τ h.symm).1 (hMN τ σ h).2.1
    · refine (hMN σ τ h).2.2.mono (fun x hx => ?_) (fun x hx => ?_)
      · exact (mem_iInter₂.1 hx τ h.symm).1
      · exact (mem_iInter₂.1 hx σ h).2
  choose O hOo hOE hOd using hsep
  -- shrink the prefixes
  have hK : ∀ b : A.Branch, ∃ k, l b ≤ k ∧ ∀ j ≤ l b, V b k ⊆ O (mv b j) (st b j) := by
    intro b
    have h1 : IsOpen (⋂ j ∈ Iic (l b), O (mv b j) (st b j)) :=
      (finite_Iic _).isOpen_biInter fun _ _ => hOo _ _
    have h2 : b.point ∈ ⋂ j ∈ Iic (l b), O (mv b j) (st b j) := by
      refine mem_iInter₂.2 fun j _ => hOE _ _ (mem_iUnion₂.2 ⟨b, ?_⟩)
      have hlen : (mv b j).length = j := by simp [mv]
      rw [hlen]
      exact ⟨⟨rfl, rfl⟩, point_mem_C b j⟩
    obtain ⟨k, hk⟩ := exists_V_subset b h1 h2
    refine ⟨max k (l b), le_max_right _ _, fun j hj => ?_⟩
    exact (V_anti b (le_max_left _ _)).trans (hk.trans (biInter_subset_of_mem (mem_Iic.2 hj)))
  choose K hKl hKV using hK
  have hKd : ∀ b c, Disjoint (P b (K b)) (Z (!col b)) ∧
      (br b ∈ Z false → br c ∈ Z true → Disjoint (P b (K b)) (P c (K c))) := by
    intro b c
    refine ⟨(hcol b).mono_left (P_anti b (hKl b)), fun hb hc => ?_⟩
    have hb' := hcolA b _ hb
    have hc' := hcolA c _ hc
    -- a common branch of two prefixes would decide both colours
    have hcommon : ∀ d, Agree b d (K b) → Agree c d (K c) → False := by
      intro d h1 h2
      have e1 := (hagree b d (h1.mono (hKl b))).2
      have e2 := (hagree c d (h2.mono (hKl c))).2
      rw [e1, hb'] at e2
      rw [hc'] at e2
      exact Bool.false_ne_true e2
    rw [disjoint_left]
    intro y hy hy'
    rcases space_cases y with ⟨d, rfl⟩ | ⟨q, rfl⟩
    · exact hcommon d hy hy'
    · obtain ⟨hd, e, he⟩ := iso_mem_P.1 hy
      obtain ⟨hd', e', he'⟩ := iso_mem_P.1 hy'
      by_cases hee : e = e'
      · subst hee
        obtain h | h := le_total (K b) (K c)
        · exact hcommon _ he (he'.mono (le_refl _))
        · exact hcommon _ he he'
      · obtain ⟨_, hmv, z, hz, hz'⟩ := edge_ne q hee
        let j := min (l b) (l c)
        have hjb : j ≤ K b := (min_le_left _ _).trans (hKl b)
        have hjc : j ≤ K c := (min_le_right _ _).trans (hKl c)
        have hm : mv b j = mv c j := by
          rw [(he.mono hjb).mv_eq, (he'.mono hjc).mv_eq]
          rw [mv_eq_iff] at hmv ⊢
          exact fun n hn => hmv n (lt_of_lt_of_le hn (hjb.trans hd))
        have hs : st b j ≠ st c j := by
          simp only [st, hb', hc']
          rcases le_total (l b) (l c) with h | h
          · have : j = l b := min_eq_left h
            rw [this, ite_eq_left le_rfl]
            split <;> simp
          · have : j = l c := min_eq_right h
            rw [this, ite_eq_left (le_refl (l c))]
            split <;> simp
        have h1 : z ∈ O (mv b j) (st b j) := by
          refine hKV b j (min_le_left _ _) ?_
          rw [he.V_eq]
          exact V_anti _ hd hz
        have h2 : z ∈ O (mv c j) (st c j) := by
          refine hKV c j (min_le_right _ _) ?_
          rw [he'.V_eq]
          exact V_anti _ hd' hz'
        rw [← hm] at h2
        exact disjoint_left.1 (hOd _ _ _ hs) h1 h2
  let U (c : Bool) : Set (Space A) :=
    (⋃ b ∈ {b : A.Branch | br b ∈ Z c}, P b (K b)) ∪
      {y | y ∈ Z c ∧ ∃ q, y = iso q}
  have hUo : ∀ c, IsOpen (U c) := by
    intro c
    refine (isOpen_biUnion fun b _ => isOpen_P _ _).union (isOpen_iff_forall_mem_open.2 ?_)
    rintro y ⟨hy, q, rfl⟩
    exact ⟨{iso q}, singleton_subset_iff.2 ⟨hy, q, rfl⟩, isOpen_iso q, rfl⟩
  have hZU : ∀ c, Z c ⊆ U c := by
    intro c y hy
    rcases space_cases y with ⟨b, rfl⟩ | ⟨q, rfl⟩
    · exact Or.inl (mem_biUnion (x := b) hy (self_mem_P _ _))
    · exact Or.inr ⟨hy, q, rfl⟩
  have hmiss : ∀ b : A.Branch, ∀ c, br b ∈ Z c → ∀ y ∈ P b (K b), y ∉ Z (!c) := by
    intro b c hb y hy
    rw [← hcolA b c hb]
    exact disjoint_left.1 (hKd b b).1 hy
  refine ⟨U false, U true, hUo _, hUo _, hZU false, hZU true, ?_⟩
  rw [disjoint_left]
  rintro y (hy | hy) (hy' | hy')
  · obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 hy
    obtain ⟨c, hc, hyc⟩ := mem_iUnion₂.1 hy'
    exact disjoint_left.1 ((hKd b c).2 hb hc) hyb hyc
  · obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 hy
    exact hmiss b false hb y hyb hy'.1
  · obtain ⟨c, hc, hyc⟩ := mem_iUnion₂.1 hy'
    exact hmiss c true hc y hyc hy.1
  · exact disjoint_left.1 hST hy.1 hy'.1

theorem not_metrizable [NormalSpace X] (A : Data X)
    (hA : ¬ ∃ U : A.I → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, A.F i ⊆ U i) ∧
      Pairwise fun i j => Disjoint (U i) (U j)) : ¬ MetrizableSpace (Space A) := by
  classical
  intro hm
  apply hA
  -- expand the label classes of branches
  let B (i : A.I) : Set (Space A) := br '' {b : A.Branch | b.label = i}
  have hBd : TopologyByExample.IsDiscreteFamily B := by
    intro y
    rcases space_cases y with ⟨c, rfl⟩ | ⟨q, rfl⟩
    · refine ⟨P c 0, isOpen_P c 0, self_mem_P c 0, fun i j => ?_⟩
      have key : ∀ i, (P c 0 ∩ B i).Nonempty → c.label = i := by
        rintro i ⟨z, hz, d, hd, rfl⟩
        exact (br_mem_P.1 hz).1.trans hd
      exact fun hi hj => (key i hi).symm.trans (key j hj)
    · refine ⟨{iso q}, isOpen_iso q, rfl, fun i j hi _ => ?_⟩
      obtain ⟨z, hz, d, _, rfl⟩ := hi
      exact absurd (mem_singleton_iff.1 hz).symm (iso_ne_br q d)
  have hBc : ∀ i, IsClosed (B i) := by
    intro i
    rw [← isOpen_compl_iff, isOpen_space]
    intro c hc
    refine ⟨0, fun z hz h => hc ?_⟩
    obtain ⟨d, hd, rfl⟩ := h
    exact ⟨c, (br_mem_P.1 hz).1.trans hd, rfl⟩
  have : ParacompactSpace (Space A) := paracompactSpace_of_pseudoMetrizableSpace
  have : CollectionwiseNormalSpace (Space A) := collectionwiseNormalSpace_of_paracompactSpace
  obtain ⟨O, hOo, hOB, hOd⟩ := CollectionwiseNormalSpace.expand (range B)
    (forall_mem_range.2 hBc) hBd.on_range
  let Q (i : A.I) : Set (Space A) := if (B i).Nonempty then O ⟨B i, i, rfl⟩ else ∅
  have hQo : ∀ i, IsOpen (Q i) := by
    intro i
    simp only [Q]
    split
    exacts [hOo _, isOpen_empty]
  have hQB : ∀ b : A.Branch, br b ∈ Q b.label := by
    intro b
    have hb : br b ∈ B b.label := ⟨b, rfl, rfl⟩
    have : Q b.label = O ⟨B b.label, b.label, rfl⟩ := ite_eq_left ⟨_, hb⟩
    rw [this]
    exact hOB _ hb
  have hQd : ∀ i j, i ≠ j → ∀ y ∈ Q i, y ∉ Q j := by
    intro i j hij y hi hj
    by_cases h1 : (B i).Nonempty
    swap
    · simp [Q, h1] at hi
    by_cases h2 : (B j).Nonempty
    swap
    · simp [Q, h2] at hj
    simp only [Q, ite_eq_left h1] at hi
    simp only [Q, ite_eq_left h2] at hj
    refine disjoint_left.1 (hOd fun h => ?_) hi hj
    have h' : B i = B j := congrArg Subtype.val h
    obtain ⟨y, hy⟩ := h1
    obtain ⟨b, hb, rfl⟩ := hy
    have hbj : br b ∈ B i := ⟨b, hb, rfl⟩
    rw [h'] at hbj
    obtain ⟨c, hc, e⟩ := hbj
    rw [br_injective e] at hc
    exact hij (hb.symm.trans hc)
  -- selected prefixes
  let sel (b : A.Branch) (k : ℕ) : Prop := P b k ⊆ Q b.label
  let T (d : List ℕ) (i : A.I) : Set A.Branch :=
    {b | b.label = i ∧ mv b d.length = d ∧ sel b d.length}
  let H (d : List ℕ) (i : A.I) : Set X := ⋃ b ∈ T d i, C b d.length
  let R (d : List ℕ) (i : A.I) : Set X := ⋃ b ∈ T d i, V b d.length
  have hRo : ∀ d i, IsOpen (R d i) := fun d i => isOpen_biUnion fun _ _ => isOpen_V _ _
  have hHR : ∀ d i, H d i ⊆ R d i := fun d i => iUnion₂_mono fun _ _ => C_subset_V _ _
  have hRW : ∀ d i, R d i ⊆ A.W i := by
    intro d i
    exact iUnion₂_subset fun b hb => hb.1 ▸ inter_subset_left
  have hRd : ∀ d i j, i ≠ j → Disjoint (R d i) (R d j) := by
    intro d i j hij
    rw [disjoint_left]
    intro x hx hx'
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 hx
    obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.1 hx'
    have hq : IsEdge ((fun e => bif e then c else b), d.length) :=
      ⟨show b.label ≠ c.label by rw [hb.1, hc.1]; exact hij,
        show mv b d.length = mv c d.length from hb.2.1.trans hc.2.1.symm, x, hxb, hxc⟩
    have h1 : iso ⟨_, hq⟩ ∈ P b d.length :=
      iso_mem_P.2 ⟨le_rfl, false, Agree.refl _ _⟩
    have h2 : iso ⟨_, hq⟩ ∈ P c d.length :=
      iso_mem_P.2 ⟨le_rfl, true, Agree.refl _ _⟩
    exact hQd i j hij _ (hb.1 ▸ hb.2.2 h1) (hc.1 ▸ hc.2.2 h2)
  have hFH : ∀ i, ∀ x ∈ A.F i, ∃ d, x ∈ H d i := by
    intro i x hx
    choose p hp using fun n => A.exists_piece x n
    let b : A.Branch := ⟨(i, p), x, hx, hp⟩
    obtain ⟨k, hk⟩ := isOpen_space.1 (hQo i) b (hQB b)
    have hlen : (mv b k).length = k := by simp [mv]
    refine ⟨mv b k, mem_iUnion₂.2 ⟨b, ⟨rfl, by rw [hlen], ?_⟩, ?_⟩⟩
    · rw [hlen]
      exact hk
    · rw [hlen]
      exact ⟨hx, mem_iInter₂.2 fun n _ => hp n⟩
  have hHc : ∀ d, IsClosed (⋃ i, H d i) := by
    intro d
    have : (⋃ i, H d i) = ⋃ b ∈ ⋃ i, T d i, C b d.length := by
      rw [biUnion_iUnion]
    rw [this]
    refine isClosed_iUnion_C A d _ fun b hb => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 hb
    exact hi.2.1
  obtain ⟨en, hen⟩ := exists_surjective_nat (List ℕ)
  have hTn : ∀ n, ∃ Tn : Set X, IsOpen Tn ∧ (⋃ i, H (en n) i) ⊆ Tn ∧
      closure Tn ⊆ ⋃ i, R (en n) i := fun n =>
    normal_exists_closure_subset (hHc _) (isOpen_iUnion fun i => hRo _ _)
      (iUnion_mono fun i => hHR _ _)
  choose Tn hTo hHT hTR using hTn
  let S (n : ℕ) (i : A.I) : Set X := Tn n ∩ R (en n) i
  let L (n : ℕ) (i : A.I) : Set X := closure (⋃ j ∈ {j | j ≠ i}, S n j)
  have hLF : ∀ n i, ∀ x ∈ A.F i, x ∉ L n i := by
    intro n i x hx hxL
    have h1 : x ∈ closure (Tn n) :=
      closure_mono (iUnion₂_subset fun _ _ => inter_subset_left) hxL
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hTR n h1)
    have h2 : Disjoint (R (en n) i) (L n i) := by
      refine Disjoint.closure_right (disjoint_iUnion₂_right.2 fun k hk => ?_) (hRo _ _)
      exact (hRd _ _ _ (Ne.symm hk)).mono_right inter_subset_right
    have hij : i ≠ j := fun h => disjoint_left.1 h2 (h ▸ hj) hxL
    exact disjoint_left.1 (A.disjoint_W _ _ hij.symm) (subset_closure (hRW _ _ hj)) hx
  let U (i : A.I) : Set X := ⋃ n, S n i \ ⋃ m ∈ Iio n, L m i
  have hUd : ∀ i j, i ≠ j → ∀ n n', n < n' → ∀ x, x ∈ S n i → x ∉ ⋃ m ∈ Iio n', L m j → False := by
    intro i j hij n n' hn x hx hx'
    exact hx' (mem_biUnion (x := n) hn (subset_closure (mem_biUnion (x := i) hij hx)))
  refine ⟨U, fun i => ?_, fun i x hx => ?_, fun i j hij => ?_⟩
  · exact isOpen_iUnion fun n => ((hTo n).inter (hRo _ _)).sdiff
      ((finite_Iio n).isClosed_biUnion fun _ _ => isClosed_closure)
  · obtain ⟨d, hd⟩ := hFH i x hx
    obtain ⟨n, rfl⟩ := hen d
    refine mem_iUnion.2 ⟨n, ⟨hHT n (mem_iUnion.2 ⟨i, hd⟩), hHR _ _ hd⟩, fun h => ?_⟩
    obtain ⟨m, _, hm⟩ := mem_iUnion₂.1 h
    exact hLF m i x hx hm
  · change Disjoint (U i) (U j)
    rw [disjoint_left]
    intro x hx hx'
    obtain ⟨n, h1, h2⟩ := mem_iUnion.1 hx
    obtain ⟨n', h1', h2'⟩ := mem_iUnion.1 hx'
    rcases lt_trichotomy n n' with h | rfl | h
    · exact hUd i j hij n n' h x h1 h2'
    · exact disjoint_left.1 (hRd _ _ _ hij) h1.2 h1'.2
    · exact hUd j i hij.symm n' n h x h1' h2

end Data

/-- **TBE-OP-0758.** If there is a normal nonmetrizable Moore space, then there is a metacompact
normal nonmetrizable Moore space. -/
theorem proved : SetTheoreticFlagship.TallNormalMooreMetacompactReduction := by
  rintro ⟨X, _, ⟨hreg, ht1, G, hG, hbase⟩, hn, hnm⟩
  have hcwn : ¬ CollectionwiseNormalSpace X := by
    intro
    apply hnm
    have hmem : ∀ n x, ∃ U ∈ G n, x ∈ U := fun n x =>
      mem_sUnion.1 ((hG n).2.symm ▸ mem_univ x)
    choose V hVG hxV using hmem
    have : Develop.Developable X := by
      refine ⟨V, fun n x => ⟨(hG n).1 _ (hVG n x), hxV n x⟩, fun x U hU => ?_⟩
      obtain ⟨O, hOU, hOo, hxO⟩ := mem_nhds_iff.1 hU
      obtain ⟨n, hn⟩ := hbase x O hOo hxO
      exact ⟨n, fun y hy z hz => hOU (hn (mem_sUnion.2 ⟨V n y, ⟨hVG n y, hy⟩, hz⟩))⟩
    exact metrizable_of_collectionwise_developable
  have hfam : ∃ S : Set (Set X), (∀ s ∈ S, IsClosed s) ∧
      TopologyByExample.IsDiscreteFamily (fun s : S => s.val) ∧
      ¬ ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ (∀ s, s.val ⊆ U s) ∧
        Pairwise (fun s t => Disjoint (U s) (U t)) := by
    by_contra h
    exact hcwn ⟨fun S hc hd => by_contra fun hU => h ⟨S, hc, hd, hU⟩⟩
  obtain ⟨S, hSc, hSd, hSU⟩ := hfam
  have hW : ∀ s : S, ∃ W : Set X, IsOpen W ∧ s.val ⊆ W ∧
      ∀ t : S, s ≠ t → Disjoint (closure W) t.val := by
    intro s
    have hcl : IsClosed (⋃ t ∈ {t : S | s ≠ t}, t.val) := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro x hx
      obtain ⟨N, hNo, hxN, hN⟩ := hSd x
      by_cases h : ∃ t : S, s ≠ t ∧ (N ∩ t.val).Nonempty
      · obtain ⟨t, hst, ht⟩ := h
        refine ⟨N \ t.val, ?_, hNo.sdiff (hSc _ t.property),
          hxN, fun hxt => hx (mem_biUnion (x := t) hst hxt)⟩
        rintro y ⟨hyN, hyt⟩ hy
        obtain ⟨u, _, hyu⟩ := mem_iUnion₂.1 hy
        exact hyt (hN u t ⟨y, hyN, hyu⟩ ht ▸ hyu)
      · refine ⟨N, fun y hyN hy => ?_, hNo, hxN⟩
        obtain ⟨t, hst, hyt⟩ := mem_iUnion₂.1 hy
        exact h ⟨t, hst, y, hyN, hyt⟩
    have hsub : s.val ⊆ (⋃ t ∈ {t : S | s ≠ t}, t.val)ᶜ := by
      intro x hx h
      obtain ⟨t, hst, hxt⟩ := mem_iUnion₂.1 h
      obtain ⟨N, _, hxN, hN⟩ := hSd x
      exact hst (hN s t ⟨x, hxN, hx⟩ ⟨x, hxN, hxt⟩)
    obtain ⟨W, hWo, hsW, hW⟩ := normal_exists_closure_subset (hSc _ s.property)
      hcl.isOpen_compl hsub
    exact ⟨W, hWo, hsW, fun t hst => disjoint_left.2 fun x hx hxt =>
      hW hx (mem_biUnion (x := t) hst hxt)⟩
  choose W hWo hFW hWd using hW
  let A : Data X :=
    { G := G
      isOpen_G := fun n => (hG n).1
      cover_G := fun n => (hG n).2
      base_G := hbase
      I := S
      F := Subtype.val
      isClosed_F := fun s => hSc _ s.property
      disc_F := hSd
      W := W
      isOpen_W := hWo
      F_subset := hFW
      disjoint_W := hWd }
  exact ⟨A.Space, inferInstance, A.moore, A.normal, A.metacompact, A.not_metrizable hSU⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0758
