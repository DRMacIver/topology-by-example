/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BranchSpace
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Separation in spaces of branches and nodes under Martin's axiom

Let `t` be a family of at most `ℵ₁` branches. Under Martin's axiom for `ℵ₁` dense sets the space
`Pt t` is regular. Given a locally constant colouring of the branches with two colours, and two
disjoint closed sets of nodes that are compatible with it, we find disjoint open sets of nodes
that contain the closed sets and, for each branch, all nodes above some initial segment. The
conditions consist of finitely many basic open sets of nodes and finitely many promises about
branches. Conditions with the same basic open sets are compatible, so the order is `σ`-centred.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BranchSpace

variable {I : Type} {t : I → ℕ → ℕ → Bool}

/-- Codes for basic open sets of nodes. -/
private abbrev Code : Type := Σ n : ℕ, (Fin n → Fin n → Bool)

/-- The basic open set with the given code. -/
private def box (t : I → ℕ → ℕ → Bool) (c : Code) : Set (Node t) :=
  {z | ∀ i j : Fin c.1, z.val i j = c.2 i j}

private theorem box_eq (n : ℕ) (y : Node t) :
    box t ⟨n, fun i j ↦ y.val i j⟩ = {z | Agree n z.val y.val} :=
  Set.ext fun _ ↦ ⟨fun h i hi j hj ↦ h ⟨i, hi⟩ ⟨j, hj⟩, fun h i j ↦ h i i.isLt j j.isLt⟩

private theorem isClopen_box (c : Code) : IsClopen (box t c) := by
  have h : box t c = ⋂ i : Fin c.1, ⋂ j : Fin c.1, {z | z.val i j = c.2 i j} := by
    ext z
    simp only [box, mem_ofPred_eq, mem_iInter]
  rw [h]
  refine isClopen_iInter_of_finite fun i ↦ isClopen_iInter_of_finite fun j ↦ ?_
  exact (isClopen_discrete {c.2 i j}).preimage
    ((continuous_apply _).comp ((continuous_apply _).comp continuous_subtypeVal))

private theorem isClosed_pre (b : Branch t) (n : ℕ) : IsClosed {y | Pre b n y} := by
  have h : {y | Pre b n y} = ⋂ i ∈ Iio n, {y | y.val i = b.val i} := by
    ext y
    simp only [Pre, mem_ofPred_eq, mem_iInter, mem_Iio]
  rw [h]
  exact isClosed_biInter fun i _ ↦ isClosed_singleton.preimage
    ((continuous_apply i).comp continuous_subtypeVal)

variable (col : Branch t → Bool) (C : Bool → Set (Node t))

/-- The conditions: basic open sets of the two colours, and promises about branches. -/
private structure Cond where
  /-- The basic open sets of each colour. -/
  g : Bool → Finset Code
  /-- The promises. -/
  F : Finset (Branch t × ℕ)
  bdd : ∀ e, ∀ c ∈ g e, ∃ k, ∀ z ∈ box t c, z.val k 0 = false
  disjC : ∀ e, ∀ c ∈ g e, ∀ z ∈ box t c, z ∉ C (!e)
  disj : ∀ e, ∀ c ∈ g e, ∀ c' ∈ g (!e), ∀ z ∈ box t c, z ∉ box t c'
  const : ∀ p ∈ F, ∀ b : Branch t, (∀ i < p.2, b.val i = p.1.val i) → col b = col p.1
  preC : ∀ p ∈ F, ∀ z, Pre p.1 p.2 z → z ∉ C (!col p.1)
  pre : ∀ p ∈ F, ∀ z, Pre p.1 p.2 z → ∀ c ∈ g (!col p.1), z ∉ box t c

variable {col C}

private instance : Preorder (Cond col C) where
  le p q := (∀ e, p.g e ⊆ q.g e) ∧ p.F ⊆ q.F
  le_refl _ := ⟨fun _ ↦ subset_rfl, subset_rfl⟩
  le_trans _ _ _ h h' := ⟨fun e ↦ (h.1 e).trans (h'.1 e), h.2.trans h'.2⟩

private instance : Nonempty (Cond col C) :=
  ⟨⟨fun _ ↦ ∅, ∅, by simp, by simp, by simp, by simp, by simp, by simp⟩⟩

private theorem isSigmaCentred : SetTheory.IsSigmaCentred (Cond col C) := by
  classical
  refine ⟨range fun g : Bool → Finset Code ↦ {p | p.g = g}, countable_range _, ?_, ?_⟩
  · rintro _ ⟨g, rfl⟩ Q hQ
    rcases Q.eq_empty_or_nonempty with rfl | ⟨p₀, hp₀⟩
    · exact ⟨Classical.arbitrary _, by simp⟩
    have hg {p : Cond col C} (hp : p ∈ Q) : p.g = g := hQ hp
    have hmem {x : Branch t × ℕ} (hx : x ∈ Q.biUnion Cond.F) : ∃ p ∈ Q, x ∈ p.F :=
      Finset.mem_biUnion.mp hx
    refine ⟨⟨g, Q.biUnion Cond.F, hg hp₀ ▸ p₀.bdd, hg hp₀ ▸ p₀.disjC, hg hp₀ ▸ p₀.disj,
      fun x hx ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩, fun p hp ↦
        ⟨fun e ↦ (congrFun (hg hp) e).le, Finset.subset_biUnion_of_mem _ hp⟩⟩ <;>
      obtain ⟨p, hp, hxp⟩ := hmem hx
    · exact p.const x hxp
    · exact p.preC x hxp
    · exact hg hp ▸ p.pre x hxp
  · exact eq_univ_of_forall fun p ↦ ⟨_, ⟨p.g, rfl⟩, rfl⟩

/-- A node that is wanted by one colour can be covered by a basic open set of this colour. -/
private theorem exists_cover (hCc : ∀ e, IsClosed (C e)) (hCd : ∀ e, Disjoint (C e) (C (!e)))
    (p : Cond col C) (y : Node t) (e : Bool)
    (hy : y ∈ C e ∨ ∃ x ∈ p.F, col x.1 = e ∧ Pre x.1 x.2 y) :
    ∃ q, p ≤ q ∧ ∃ c ∈ q.g e, y ∈ box t c := by
  classical
  -- the node avoids everything of the other colour
  have h1 : y ∉ C (!e) := by
    rcases hy with hy | ⟨x, hx, rfl, hxy⟩
    exacts [disjoint_left.mp (hCd e) hy, p.preC x hx y hxy]
  have h2 : ∀ c ∈ p.g (!e), y ∉ box t c := by
    rcases hy with hy | ⟨x, hx, rfl, hxy⟩
    · intro c hc hyc
      have := p.disjC _ c hc y hyc
      rw [Bool.not_not] at this
      exact this hy
    · exact p.pre x hx y hxy
  have h3 : ∀ x ∈ p.F, col x.1 = !e → ¬ Pre x.1 x.2 y := by
    intro x hx hxe hxy
    rcases hy with hy | ⟨x', hx', hxe', hxy'⟩
    · have := p.preC x hx y hxy
      rw [hxe, Bool.not_not] at this
      exact this hy
    · have h4 : col x.1 = col x'.1 := by
        rcases le_total x.2 x'.2 with h | h
        · exact (p.const x hx x'.1 fun i hi ↦
            (hxy' i (hi.trans_le h)).symm.trans (hxy i hi)).symm
        · exact p.const x' hx' x.1 fun i hi ↦
            (hxy i (hi.trans_le h)).symm.trans (hxy' i hi)
      rw [hxe, hxe'] at h4
      cases e <;> cases h4
  let W : Set (Node t) := (C (!e))ᶜ ∩ (⋂ c ∈ p.g (!e), (box t c)ᶜ) ∩
    ⋂ x ∈ p.F, {z | col x.1 = !e → ¬ Pre x.1 x.2 z}
  have hW : IsOpen W := by
    refine ((hCc _).isOpen_compl.inter (isOpen_biInter_finset fun c _ ↦
      (isClopen_box c).isClosed.isOpen_compl)).inter (isOpen_biInter_finset fun x _ ↦ ?_)
    by_cases hx : col x.1 = !e
    · convert (isClosed_pre x.1 x.2).isOpen_compl using 1
      exact Set.ext fun z ↦ ⟨fun h ↦ h hx, fun h _ ↦ h⟩
    · convert isOpen_univ using 1
      exact eq_univ_of_forall fun z h ↦ (hx h).elim
  obtain ⟨M, hM⟩ := exists_agree hW (y := y) ⟨⟨h1, mem_iInter₂.mpr h2⟩, mem_iInter₂.mpr h3⟩
  obtain ⟨k, hk⟩ := y.exists_length
  let c : Code := ⟨max M (k + 1), fun i j ↦ y.val i j⟩
  have hc {z : Node t} (hz : z ∈ box t c) : Agree (max M (k + 1)) z.val y.val := by
    rwa [box_eq] at hz
  have hcW {z : Node t} (hz : z ∈ box t c) : z ∈ W := hM z ((hc hz).mono (le_max_left _ _))
  have hyc : y ∈ box t c := by
    rw [box_eq]
    exact fun _ _ _ _ ↦ rfl
  let g (d : Bool) : Finset Code := if d = e then insert c (p.g d) else p.g d
  have hg {d : Bool} {c' : Code} (h : c' ∈ g d) : (d = e ∧ c' = c) ∨ c' ∈ p.g d := by
    by_cases hd : d = e
    · have h' : c' ∈ insert c (p.g d) := by rwa [show g d = _ from ite_eq_left hd] at h
      exact (Finset.mem_insert.mp h').imp (fun h ↦ ⟨hd, h⟩) id
    · rw [show g d = _ from ite_eq_right hd] at h
      exact .inr h
  have hne : (!e) ≠ e := by cases e <;> simp
  refine ⟨⟨g, p.F, ?_, ?_, ?_, p.const, p.preC, ?_⟩, ⟨fun d ↦ ?_, subset_rfl⟩, c, ?_, hyc⟩
  · intro d c' hc'
    rcases hg hc' with ⟨-, rfl⟩ | h
    · refine ⟨k, fun z hz ↦ ?_⟩
      rw [hc hz k (lt_max_of_lt_right (Nat.lt_succ_self k)) 0
        (lt_max_of_lt_right (Nat.succ_pos k)), hk]
    · exact p.bdd d c' h
  · intro d c' hc' z hz
    rcases hg hc' with ⟨rfl, rfl⟩ | h
    · exact (hcW hz).1.1
    · exact p.disjC d c' h z hz
  · intro d c' hc' c'' hc'' z hz hz'
    rcases hg hc' with ⟨rfl, rfl⟩ | h <;> rcases hg hc'' with ⟨h', rfl⟩ | h'
    · exact hne h'
    · exact mem_iInter₂.mp (hcW hz).1.2 c'' h' hz'
    · have h3 : d = !e := by rw [← h', Bool.not_not]
      exact mem_iInter₂.mp (hcW hz').1.2 c' (h3 ▸ h) hz
    · exact p.disj d c' h c'' h' z hz hz'
  · intro x hx z hz c' hc' hzc
    rcases hg hc' with ⟨h', rfl⟩ | h
    · exact mem_iInter₂.mp (hcW hzc).2 x hx (by rw [← h', Bool.not_not]) hz
    · exact p.pre x hx z hz c' h hzc
  · change p.g d ⊆ if d = e then insert c (p.g d) else p.g d
    split_ifs
    exacts [Finset.subset_insert _ _, subset_rfl]
  · change c ∈ if e = e then insert c (p.g e) else p.g e
    rw [ite_eq_left rfl]
    exact Finset.mem_insert_self _ _

/-- A promise can be made about each branch. -/
private theorem exists_promise
    (hcol : ∀ b, ∃ n, ∀ b' : Branch t, (∀ i < n, b'.val i = b.val i) → col b' = col b)
    (hC : ∀ b, ∃ n, ∀ z, Pre b n z → z ∉ C (!col b)) (p : Cond col C) (b : Branch t) :
    ∃ q, p ≤ q ∧ ∃ n, (b, n) ∈ q.F := by
  classical
  obtain ⟨n₁, h1⟩ := hcol b
  obtain ⟨n₂, h2⟩ := hC b
  choose! k hk using p.bdd
  let n := max (max n₁ n₂) ((p.g (!col b)).sup (k (!col b)) + 1)
  have hn1 : n₁ ≤ n := (le_max_left _ _).trans (le_max_left _ _)
  have hn2 : n₂ ≤ n := (le_max_right _ _).trans (le_max_left _ _)
  refine ⟨⟨p.g, insert (b, n) p.F, p.bdd, p.disjC, p.disj, fun x hx ↦ ?_, fun x hx ↦ ?_,
    fun x hx ↦ ?_⟩, ⟨fun _ ↦ subset_rfl, Finset.subset_insert _ _⟩, n,
      Finset.mem_insert_self _ _⟩ <;> rcases Finset.mem_insert.mp hx with rfl | hx
  · exact fun b' hb' ↦ h1 b' fun i hi ↦ hb' i (hi.trans_le hn1)
  · exact p.const x hx
  · exact fun z hz ↦ h2 z (hz.mono hn2)
  · exact p.preC x hx
  · intro z hz c hc hzc
    refine not_pre (hk _ c hc z hzc) ?_ hz
    exact lt_max_of_lt_right (Nat.lt_succ_of_le (Finset.le_sup (f := k (!col b)) hc))
  · exact p.pre x hx

/-- Under Martin's axiom for `ℵ₁` dense sets, closed sets of nodes that are compatible with a
colouring of the branches have disjoint open neighbourhoods compatible with the colouring. -/
private theorem exists_open (hMA : SetTheory.MartinsAxiomKappa (ℵ₁ : Cardinal.{0})) (hI : #I ≤ ℵ₁)
    (hcol : ∀ b, ∃ n, ∀ b' : Branch t, (∀ i < n, b'.val i = b.val i) → col b' = col b)
    (hCc : ∀ e, IsClosed (C e)) (hCd : ∀ e, Disjoint (C e) (C (!e)))
    (hC : ∀ b, ∃ n, ∀ z, Pre b n z → z ∉ C (!col b)) :
    ∃ G : Bool → Set (Node t), (∀ e, IsOpen (G e)) ∧ Disjoint (G true) (G false) ∧
      (∀ e, C e ⊆ G e) ∧ ∀ b, ∃ n, ∀ z, Pre b n z → z ∈ G (col b) := by
  classical
  have hb : #(Branch t) ≤ ℵ₁ := (mk_le_of_surjective (f := fun d : I ↦
    (⟨branch t d, d, rfl⟩ : Branch t)) (by rintro ⟨_, d, rfl⟩; exact ⟨d, rfl⟩)).trans hI
  have hy : #(Node t) ≤ ℵ₁ := by
    refine (mk_le_of_surjective (f := fun x : I × ℕ ↦ (⟨_, x.1, x.2, rfl⟩ : Node t))
      (by rintro ⟨_, d, k, rfl⟩; exact ⟨(d, k), rfl⟩)).trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_le_of_le (aleph0_le_aleph 1) hI (aleph0_le_aleph 1)
  let D : Branch t ⊕ (Bool × Node t) ⊕ (Node t × Branch t × ℕ) → Set (Cond col C)
    | .inl b => {p | ∃ n, (b, n) ∈ p.F}
    | .inr (.inl (e, y)) => {p | y ∈ C e → ∃ c ∈ p.g e, y ∈ box t c}
    | .inr (.inr (y, b, n)) => {p | (∃ c ∈ p.g (col b), y ∈ box t c) ∨
        ∀ q, p ≤ q → (b, n) ∈ q.F → ¬ Pre b n y}
  have hD (x) : IsUpperSet (D x) ∧ IsCofinal (D x) := by
    rcases x with b | ⟨e, y⟩ | ⟨y, b, n⟩
    · exact ⟨fun p q hpq ⟨n, hn⟩ ↦ ⟨n, hpq.2 hn⟩, fun p ↦
        let ⟨q, hq, h⟩ := exists_promise hcol hC p b; ⟨q, h, hq⟩⟩
    · refine ⟨fun p q hpq h hyC ↦ ?_, fun p ↦ ?_⟩
      · obtain ⟨c, hc, hyc⟩ := h hyC
        exact ⟨c, hpq.1 e hc, hyc⟩
      · by_cases hyC : y ∈ C e
        · obtain ⟨q, hq, h⟩ := exists_cover hCc hCd p y e (.inl hyC)
          exact ⟨q, fun _ ↦ h, hq⟩
        · exact ⟨p, fun h ↦ (hyC h).elim, le_rfl⟩
    · refine ⟨fun p q hpq h ↦ h.imp (fun ⟨c, hc, hyc⟩ ↦ ⟨c, hpq.1 _ hc, hyc⟩)
        fun h r hr ↦ h r (hpq.trans hr), fun p ↦ ?_⟩
      by_cases h : ∀ q, p ≤ q → (b, n) ∈ q.F → ¬ Pre b n y
      · exact ⟨p, .inr h, le_rfl⟩
      · push Not at h
        obtain ⟨q, hq, hbq, hby⟩ := h
        obtain ⟨r, hr, h⟩ := exists_cover hCc hCd q y (col b) (.inr ⟨_, hbq, rfl, hby⟩)
        exact ⟨r, .inl h, hq.trans hr⟩
  obtain ⟨𝒢, ⟨-, hdir, -⟩, h𝒢⟩ := hMA (Cond col C) (SetTheory.isSigmaCentred_ccc isSigmaCentred)
    (range D) (by rintro _ ⟨x, rfl⟩; exact hD x) (by
      have h0 : (ℵ₀ : Cardinal.{0}) ≤ ℵ₁ := aleph0_le_aleph 1
      refine mk_range_le.trans ?_
      rw [mk_sum, mk_sum, mk_prod, mk_prod, mk_prod]
      simp only [lift_id, mk_nat, mk_bool]
      refine add_le_of_le h0 hb (add_le_of_le h0
        (mul_le_of_le h0 (natCast_lt_aleph0 (n := 2) |>.le.trans h0) hy)
        (mul_le_of_le h0 hy (mul_le_of_le h0 hb h0))))
  have hgen (x) : ∃ p ∈ 𝒢, p ∈ D x := h𝒢 _ (mem_range_self x)
  refine ⟨fun e ↦ {z | ∃ p ∈ 𝒢, ∃ c ∈ p.g e, z ∈ box t c}, fun e ↦ ?_, ?_, fun e y hy ↦ ?_,
    fun b ↦ ?_⟩
  · refine isOpen_iff_forall_mem_open.mpr ?_
    rintro z ⟨p, hp, c, hc, hz⟩
    exact ⟨box t c, fun w hw ↦ ⟨p, hp, c, hc, hw⟩, (isClopen_box c).isOpen, hz⟩
  · rw [disjoint_left]
    rintro z ⟨p, hp, c, hc, hz⟩ ⟨q, hq, c', hc', hz'⟩
    obtain ⟨r, -, hpr, hqr⟩ := hdir p hp q hq
    exact r.disj true c (hpr.1 _ hc) c' (hqr.1 _ hc') z hz hz'
  · obtain ⟨p, hp, h⟩ := hgen (.inr (.inl (e, y)))
    exact ⟨p, hp, h hy⟩
  · obtain ⟨p, hp, n, hn⟩ := hgen (.inl b)
    refine ⟨n, fun z hz ↦ ?_⟩
    obtain ⟨q, hq, h⟩ := hgen (.inr (.inr (z, b, n)))
    obtain ⟨r, -, hpr, hqr⟩ := hdir p hp q hq
    exact ⟨q, hq, h.resolve_right fun h ↦ h r hqr (hpr.2 hn) hz⟩

/-- Under Martin's axiom for `ℵ₁` dense sets, the space of nodes and branches of a family of at
most `ℵ₁` branches is regular. -/
public theorem regularSpace (hMA : SetTheory.MartinsAxiomKappa (ℵ₁ : Cardinal.{0}))
    (hI : #I ≤ ℵ₁) : RegularSpace (Pt t) := by
  classical
  refine .of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨h1, h2, h3⟩ := isOpen_pt.mp hV
  cases x with
  | node y =>
    obtain ⟨n, hn⟩ := exists_agree h1 (y := y) hxV
    obtain ⟨k, hk⟩ := y.exists_length
    let B : Set (Node t) := {z | Agree (max n (k + 1)) z.val y.val}
    have hB : IsClopen B := isClopen_agree _ _
    have hBk {z : Node t} (hz : z ∈ B) : z.val k 0 = false := by
      rw [hz k (lt_max_of_lt_right (Nat.lt_succ_self k)) 0
        (lt_max_of_lt_right (Nat.succ_pos k)), hk]
    refine ⟨Pt.node '' B, IsOpen.mem_nhds (isOpen_pt.mpr ⟨?_, ?_, ?_⟩)
      ⟨y, fun _ _ _ _ ↦ rfl, rfl⟩, isOpen_compl_iff.mp (isOpen_pt.mpr ⟨?_, ?_, fun b _ ↦ ?_⟩),
      Subset.trans ?_ hVU⟩
    · rw [node_injective.preimage_image]
      exact hB.isOpen
    · convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun b ⟨z, _, hz⟩ ↦ by cases hz
    · rintro b ⟨z, -, hz⟩
      cases hz
    · rw [preimage_compl, node_injective.preimage_image]
      exact hB.compl.isOpen
    · convert isOpen_univ using 1
      refine eq_univ_of_forall fun b ↦ ?_
      rintro ⟨z, _, hz⟩
      cases hz
    · refine ⟨k + 1, fun z hz ↦ ?_⟩
      rintro ⟨w, hw, hwz⟩
      obtain rfl := node_injective hwz
      exact not_pre (hBk hw) (Nat.lt_succ_self k) hz
    · rintro _ ⟨z, hz, rfl⟩
      exact hn z (Agree.mono hz (le_max_left _ _))
  | br b₀ =>
    obtain ⟨m, hm⟩ := exists_agree h2 (y := b₀) hxV
    let col (b : Branch t) : Bool := decide (Agree m b.val b₀.val)
    let C (e : Bool) : Set (Node t) := if e = true then ∅ else (Pt.node ⁻¹' V)ᶜ
    have hcolU (e : Bool) : IsOpen {b | col b = e} := by
      have h := isClopen_agree (p := fun b ↦ ∃ d, b = branch t d) m b₀.val
      cases e
      · convert h.compl.isOpen using 1
        exact Set.ext fun b ↦ decide_eq_false_iff_not
      · convert h.isOpen using 1
        exact Set.ext fun b ↦ decide_eq_true_iff
    obtain ⟨G, hG, hGd, hCG, hGb⟩ := exists_open (col := col) (C := C) hMA hI
      (fun b ↦ ⟨m, fun b' hb' ↦ decide_eq_decide.mpr
        ⟨fun h i hi j hj ↦ (congrFun (hb' i hi) j).symm.trans (h i hi j hj),
          fun h i hi j hj ↦ (congrFun (hb' i hi) j).trans (h i hi j hj)⟩⟩)
      (fun e ↦ by
        cases e
        exacts [h1.isClosed_compl, isClosed_empty])
      (fun e ↦ by
        cases e
        exacts [disjoint_empty _, empty_disjoint _])
      (fun b ↦ by
        cases hb : col b
        · exact ⟨0, fun z _ h ↦ h⟩
        · obtain ⟨n, hn⟩ := h3 b (hm b (decide_eq_true_iff.mp hb))
          exact ⟨n, fun z hz h ↦ h (hn z hz)⟩)
    have hopen (e : Bool) : IsOpen (Pt.node '' G e ∪ Pt.br '' {b | col b = e}) := by
      have hbr : Function.Injective (Pt.br (t := t)) := fun _ _ h ↦ Pt.br.inj h
      refine isOpen_pt.mpr ⟨?_, ?_, ?_⟩
      · convert hG e using 1
        ext z
        simp
      · convert hcolU e using 1
        ext b
        simp
      · rintro b (⟨z, -, hz⟩ | ⟨b', hb', hbb⟩)
        · cases hz
        · obtain rfl := hbr hbb
          obtain ⟨n, hn⟩ := hGb b'
          exact ⟨n, fun z hz ↦ .inl ⟨z, (show col b' = e from hb') ▸ hn z hz, rfl⟩⟩
    refine ⟨(Pt.node '' G false ∪ Pt.br '' {b | col b = false})ᶜ, mem_of_superset
      ((hopen true).mem_nhds (.inr ⟨b₀, decide_eq_true_iff.mpr fun _ _ _ _ ↦ rfl, rfl⟩)) ?_,
      (hopen false).isClosed_compl, Subset.trans ?_ hVU⟩
    · rintro _ (⟨z, hz, rfl⟩ | ⟨b, hb, rfl⟩) (⟨w, hw, h⟩ | ⟨c, hc, h⟩)
      · exact disjoint_left.mp hGd hz (node_injective h ▸ hw)
      · cases h
      · cases h
      · obtain rfl := Pt.br.inj h
        exact Bool.noConfusion ((show col c = true from hb).symm.trans hc)
    · rintro (z | b) h
      · by_contra hz
        exact h (.inl ⟨z, hCG false hz, rfl⟩)
      · refine hm b (decide_eq_true_iff.mp ?_)
        cases hb : col b
        · exact (h (.inr ⟨b, hb, rfl⟩)).elim
        · exact hb

end TopologyByExample.OpenProblems.Resolved.BranchSpace
