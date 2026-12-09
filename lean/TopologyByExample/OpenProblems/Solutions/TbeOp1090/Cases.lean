/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.Cube
public import TopologyByExample.OpenProblems.Solutions.TbeOp1090.CountablyTight

/-!
# Monotone covers of a cylinder in `2^{ω₁}` have a big member

Let `K f`, `f : ℕ → ℕ`, be closed subsets of the Cantor cube `ω₁ → Bool`, monotone for the
pointwise order, covering a cylinder `cyl D₀ r₀` over a countable set. Dow and Hart showed that
some `K f ∩ cyl D₀ r₀` is big. Their proof splits into three cases according to the bounding and
dominating numbers; we phrase the cases without naming these cardinals:

* case A: some family `F : ω₁ → (ℕ → ℕ)` dominates every function pointwise (`𝔡 = ℵ₁`);
* case C: every family `F : ω₁ → (ℕ → ℕ)` is bounded modulo finite sets (`𝔟 > ℵ₁`);
* case B: neither (`𝔡 > 𝔟 = ℵ₁`). This case uses a statement that Dow and Hart attribute to
  Todorčević; it is stated here as the proposition `TodorcevicLemma` and taken as a hypothesis
  (it is proved in `TodDensity.lean` and `TodJump.lean`).

## Main results

* `exists_bigAbove_caseA`, `exists_bigAbove_caseC`, `exists_bigAbove_caseB`;
* `exists_bigAbove_of_todorcevic`: the covering lemma, given `TodorcevicLemma`;
* `bigCoverProperty_of_todorcevic`: `BigCoverProperty OmegaOne`, given `TodorcevicLemma`.

## References

* A. Dow and K. P. Hart, *Compact spaces with a ℙ-diagonal*, Indag. Math. 27 (2016) 721–726,
  lemma on order-preserving covers of `2^{ω₁}` and the remarks following it.
* S. Todorčević, *Partition Problems in Topology*, Contemp. Math. 84, AMS, 1989, Theorem 1.3,
  as cited by Dow and Hart (the book was not consulted).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1090

/-! ## Generalities -/

/-- Building a sequence by choosing each term from the previous one. -/
theorem exists_seq_of_step {α : Type*} (P : ℕ → α → Prop) (R : ℕ → α → α → Prop) (a₀ : α)
    (h₀ : P 0 a₀) (hstep : ∀ n a, P n a → ∃ b, P (n + 1) b ∧ R n a b) :
    ∃ s : ℕ → α, s 0 = a₀ ∧ ∀ n, P n (s n) ∧ R n (s n) (s (n + 1)) := by
  classical
  let next : ℕ → α → α := fun n a ↦ if h : P n a then (hstep n a h).choose else a
  let s : ℕ → α := fun n ↦ Nat.rec a₀ (fun n a ↦ next n a) n
  have hsucc : ∀ n, s (n + 1) = next n (s n) := fun _ ↦ rfl
  have hP : ∀ n, P n (s n) := by
    intro n
    induction n with
    | zero => exact h₀
    | succ n ih =>
      rw [hsucc]; simp only [next, dite_eq_left_of_eq_true (eq_true ih)]
      exact (hstep n _ ih).choose_spec.1
  refine ⟨s, rfl, fun n ↦ ⟨hP n, ?_⟩⟩
  rw [hsucc]; simp only [next, dite_eq_left_of_eq_true (eq_true (hP n))]
  exact (hstep n _ (hP n)).choose_spec.2

/-- If each function of a sequence agrees with the previous one below its index, the sequence
stabilizes pointwise to a limit agreeing with the `n`-th function below `n`. -/
theorem exists_limit_of_stable (g : ℕ → ℕ → ℕ) (hg : ∀ n, ∀ i < n, g (n + 1) i = g n i) :
    ∃ h : ℕ → ℕ, ∀ n, ∀ i < n, g n i = h i := by
  have hstab : ∀ i n m, i < n → n ≤ m → g m i = g n i := by
    intro i n m hin hnm
    induction m, hnm using Nat.le_induction with
    | base => rfl
    | succ m hm ih => exact (hg m i (lt_of_lt_of_le hin hm)).trans ih
  exact ⟨fun i ↦ g (i + 1) i, fun n i hi ↦ hstab i (i + 1) n (Nat.lt_succ_self i) hi⟩

/-- An equivalence between finite subsets of `ω₁ × Bool` and `ω₁`. -/
theorem nonempty_equiv_finset : Nonempty (Finset (OmegaOne × Bool) ≃ OmegaOne) := by
  rw [← Cardinal.eq, Cardinal.mk_finset_of_infinite, Cardinal.mk_prod, Cardinal.lift_id,
    Cardinal.lift_id, Cardinal.mk_bool]
  exact Cardinal.mul_eq_left (Cardinal.aleph0_le_mk _)
    (le_trans (by norm_num) (Cardinal.aleph0_le_mk _)) two_ne_zero

/-- An equivalence between `ω₁ × ℕ` and `ω₁`. -/
theorem nonempty_equiv_prod_nat : Nonempty (OmegaOne × ℕ ≃ OmegaOne) := by
  rw [← Cardinal.eq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  exact Cardinal.mul_eq_left (Cardinal.aleph0_le_mk _) (Cardinal.aleph0_le_mk _)
    Cardinal.aleph0_ne_zero

/-! ## Extensions of countable conditions -/

/-- `(D', r')` extends `(D, r)`: `D ⊆ D'` and `r'` agrees with `r` on `D`. -/
def Ext (D : Set OmegaOne) (r : OmegaOne → Bool) (D' : Set OmegaOne) (r' : OmegaOne → Bool) :
    Prop :=
  D ⊆ D' ∧ ∀ γ ∈ D, r' γ = r γ

theorem Ext.refl (D : Set OmegaOne) (r : OmegaOne → Bool) : Ext D r D r :=
  ⟨subset_rfl, fun _ _ ↦ rfl⟩

theorem Ext.trans {D D' D'' : Set OmegaOne} {r r' r'' : OmegaOne → Bool} (h : Ext D r D' r')
    (h' : Ext D' r' D'' r'') : Ext D r D'' r'' :=
  ⟨h.1.trans h'.1, fun γ hγ ↦ (h'.2 γ (h.1 hγ)).trans (h.2 γ hγ)⟩

theorem Ext.cyl_subset {D D' : Set OmegaOne} {r r' : OmegaOne → Bool} (h : Ext D r D' r') :
    cyl D' r' ⊆ cyl D r :=
  cyl_subset_cyl h.1 h.2

/-- A sequence of countable conditions, each extending the previous one, has a countable
common extension. -/
theorem exists_ext_of_chain (D : ℕ → Set OmegaOne) (r : ℕ → OmegaOne → Bool)
    (hD : ∀ n, (D n).Countable) (hc : ∀ n, Ext (D n) (r n) (D (n + 1)) (r (n + 1))) :
    ∃ D' r', D'.Countable ∧ ∀ n, Ext (D n) (r n) D' r' := by
  classical
  have hmono : ∀ n m, n ≤ m → Ext (D n) (r n) (D m) (r m) := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact Ext.refl _ _
    | succ m _ ih => exact ih.trans (hc m)
  refine ⟨⋃ n, D n, fun γ ↦ if h : ∃ n, γ ∈ D n then r (Nat.find h) γ else false,
    countable_iUnion hD, fun n ↦ ⟨subset_iUnion D n, fun γ hγ ↦ ?_⟩⟩
  have hex : ∃ n, γ ∈ D n := ⟨n, hγ⟩
  simp only [hex, ↓reduceDIte]
  exact ((hmono _ n (Nat.find_min' hex hγ)).2 γ (Nat.find_spec hex)).symm

/-- A transfinite version: if every countable extension of `(D₀, r₀)` can be extended so as to
satisfy `Q α`, then a single point lies in cylinders satisfying every `Q α`. -/
theorem exists_point_of_step {D₀ : Set OmegaOne} (hD₀ : D₀.Countable) (r₀ : OmegaOne → Bool)
    (Q : OmegaOne → Set OmegaOne → (OmegaOne → Bool) → Prop)
    (hQ : ∀ α D r, D.Countable → Ext D₀ r₀ D r →
      ∃ D' r', D'.Countable ∧ Ext D r D' r' ∧ Q α D' r') :
    ∃ x ∈ cyl D₀ r₀, ∀ α, ∃ D r, Q α D r ∧ x ∈ cyl D r := by
  classical
  let C := Set OmegaOne × (OmegaOne → Bool)
  let Good : C → Prop := fun c ↦ c.1.Countable ∧ Ext D₀ r₀ c.1 c.2
  let step : OmegaOne → C → C := fun α c ↦
    if h : Good c then ((hQ α c.1 c.2 h.1 h.2).choose, (hQ α c.1 c.2 h.1 h.2).choose_spec.choose)
    else c
  have hstep : ∀ α c, Good c → Good (step α c) ∧ Ext c.1 c.2 (step α c).1 (step α c).2 ∧
      Q α (step α c).1 (step α c).2 := by
    intro α c hc
    simp only [step, hc, ↓reduceDIte]
    obtain ⟨h1, h2, h3⟩ := (hQ α c.1 c.2 hc.1 hc.2).choose_spec.choose_spec
    exact ⟨⟨h1, hc.2.trans h2⟩, h2, h3⟩
  let U : (α : OmegaOne) → ((β : OmegaOne) → β < α → C) → C := fun α G ↦
    (D₀ ∪ ⋃ β, ⋃ (hβ : β < α), (G β hβ).1, fun γ ↦
      if h : ∃ β, ∃ hβ : β < α, γ ∈ (G β hβ).1 then (G h.choose h.choose_spec.choose).2 γ
      else r₀ γ)
  let c : OmegaOne → C := wellFounded_lt.fix fun α G ↦ step α (U α G)
  have hc : ∀ α, c α = step α (U α fun β _ ↦ c β) := fun α ↦
    wellFounded_lt.fix_eq _ α
  -- The invariant.
  have hinv : ∀ α, Good (c α) ∧ Q α (c α).1 (c α).2 ∧
      ∀ β < α, Ext (c β).1 (c β).2 (c α).1 (c α).2 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
    -- Properties of the union of the earlier conditions.
    have hcomp : ∀ β β', β < α → β' < α → ∀ γ ∈ (c β).1, γ ∈ (c β').1 →
        (c β).2 γ = (c β').2 γ := by
      intro β β' hβ hβ' γ hγ hγ'
      rcases lt_trichotomy β β' with h | rfl | h
      · exact ((ih β' hβ').2.2 β h).2 γ hγ |>.symm
      · rfl
      · exact ((ih β hβ).2.2 β' h).2 γ hγ'
    set u := U α fun β _ ↦ c β with hu
    have hgood : Good u := by
      refine ⟨hD₀.union ?_, subset_union_left, fun γ hγ ↦ ?_⟩
      · exact (OmegaOne.countable_Iio α).biUnion fun β hβ ↦ (ih β hβ).1.1
      · simp only [hu, U]
        split_ifs with h
        · exact (ih _ h.choose_spec.choose).1.2.2 γ hγ
        · rfl
    have hext : ∀ β < α, Ext (c β).1 (c β).2 u.1 u.2 := by
      intro β hβ
      refine ⟨fun γ hγ ↦ Or.inr (mem_iUnion₂.2 ⟨β, hβ, hγ⟩), fun γ hγ ↦ ?_⟩
      have h : ∃ β, ∃ hβ : β < α, γ ∈ (c β).1 := ⟨β, hβ, hγ⟩
      simp only [hu, U, h, ↓reduceDIte]
      exact hcomp _ _ h.choose_spec.choose hβ γ h.choose_spec.choose_spec hγ
    obtain ⟨h1, h2, h3⟩ := hstep α u hgood
    rw [hc α]
    exact ⟨h1, h3, fun β hβ ↦ (hext β hβ).trans h2⟩
  -- The point.
  let x : OmegaOne → Bool := fun γ ↦ if h : ∃ α, γ ∈ (c α).1 then (c h.choose).2 γ else r₀ γ
  have hx : ∀ α, x ∈ cyl (c α).1 (c α).2 := by
    intro α γ hγ
    have h : ∃ α, γ ∈ (c α).1 := ⟨α, hγ⟩
    simp only [x, h, ↓reduceDIte]
    rcases lt_trichotomy h.choose α with hl | he | hl
    · exact ((hinv α).2.2 _ hl).2 γ h.choose_spec |>.symm
    · rw [he]
    · exact ((hinv _).2.2 α hl).2 γ hγ
  refine ⟨x, fun γ hγ ↦ ?_, fun α ↦ ⟨_, _, (hinv α).2.1, hx α⟩⟩
  have hα := (hinv ⊥).1.2
  exact (hx ⊥ γ (hα.1 hγ)).trans (hα.2 γ hγ)

/-! ## The sets `cubeK K t` -/

section CubeK

variable {K : (ℕ → ℕ) → Set (OmegaOne → Bool)}

/-- The union of the sets `K f` over the functions `f` extending `t`. -/
def cubeK (K : (ℕ → ℕ) → Set (OmegaOne → Bool)) (t : List ℕ) : Set (OmegaOne → Bool) :=
  ⋃ f, ⋃ (_ : Extends f t), K f

theorem subset_cubeK {f : ℕ → ℕ} {t : List ℕ} (hf : Extends f t) : K f ⊆ cubeK K t :=
  fun _ hp ↦ mem_iUnion₂.2 ⟨f, hf, hp⟩

theorem cubeK_pre_congr {g h : ℕ → ℕ} {n : ℕ} (hgh : ∀ i < n, g i = h i) :
    cubeK K (pre g n) = cubeK K (pre h n) := by
  ext x
  simp only [cubeK, mem_iUnion, extends_pre_iff, exists_prop]
  constructor
  · rintro ⟨f, hf, hx⟩; exact ⟨f, fun i hi ↦ (hf i hi).trans (hgh i hi), hx⟩
  · rintro ⟨f, hf, hx⟩; exact ⟨f, fun i hi ↦ (hf i hi).trans (hgh i hi).symm, hx⟩

theorem cubeK_pre_zero (g : ℕ → ℕ) : cubeK K (pre g 0) = ⋃ f, K f := by
  ext x
  simp [cubeK, extends_pre_iff]

theorem cubeK_pre_eq_iUnion (g : ℕ → ℕ) (n : ℕ) :
    cubeK K (pre g n) = ⋃ k, cubeK K (pre (Function.update g n k) (n + 1)) := by
  ext x
  simp only [cubeK, mem_iUnion, extends_pre_iff, exists_prop]
  constructor
  · rintro ⟨f, hf, hx⟩
    refine ⟨f n, f, fun i hi ↦ ?_, hx⟩
    rcases (Nat.lt_succ_iff.1 hi).eq_or_lt with rfl | hi'
    · simp
    · rw [Function.update_of_ne hi'.ne, hf i hi']
  · rintro ⟨k, f, hf, hx⟩
    refine ⟨f, fun i hi ↦ ?_, hx⟩
    rw [hf i (Nat.lt_succ_of_lt hi), Function.update_of_ne hi.ne]

end CubeK

/-! ## The three cases -/

/-- The finite set of coordinates of a finite subset of `ω₁ × Bool`. -/
def fstSet (p : Finset (OmegaOne × Bool)) : Finset OmegaOne := p.image Prod.fst

/-- The values read off a finite subset of `ω₁ × Bool`. -/
def sndFun (p : Finset (OmegaOne × Bool)) : OmegaOne → Bool := fun α ↦ decide ((α, true) ∈ p)

/-- The graph of `v` on `s`. -/
def graphOn (s : Finset OmegaOne) (v : OmegaOne → Bool) : Finset (OmegaOne × Bool) :=
  s.image fun α ↦ (α, v α)

theorem fstSet_graphOn (s : Finset OmegaOne) (v : OmegaOne → Bool) :
    fstSet (graphOn s v) = s := by
  ext α
  simp [fstSet, graphOn]

theorem box_graphOn (s : Finset OmegaOne) (v : OmegaOne → Bool) :
    box (fstSet (graphOn s v)) (sndFun (graphOn s v)) = box s v := by
  rw [fstSet_graphOn]
  ext x
  simp only [box, mem_ofPred_eq]
  refine forall₂_congr fun α hα ↦ ?_
  have : sndFun (graphOn s v) α = v α := by
    simp only [sndFun, graphOn, Finset.mem_image, Prod.mk.injEq]
    cases hv : v α
    · simp only [decide_eq_false_iff_not, not_exists, not_and]
      intro β _ h1 h2
      subst h1
      rw [hv] at h2
      exact Bool.false_ne_true h2
    · simp only [decide_eq_true_eq]
      exact ⟨α, hα, rfl, hv⟩
  rw [this]

variable {K : (ℕ → ℕ) → Set (OmegaOne → Bool)} (hKc : ∀ f, IsClosed (K f))
  (hKm : ∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → K f ⊆ K g) {D₀ : Set OmegaOne} (hD₀ : D₀.Countable)
  {r₀ : OmegaOne → Bool} (hcov : cyl D₀ r₀ ⊆ ⋃ f, K f)

include hKc hKm hD₀ hcov in
/-- **Case A** (`𝔡 = ℵ₁`): a family indexed by `ω₁` dominates every function pointwise. -/
theorem exists_bigAbove_caseA (hA : ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α) :
    ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  by_contra hno
  obtain ⟨F, hF⟩ := hA
  obtain ⟨x, hx₀, hx⟩ := exists_point_of_step hD₀ r₀
    (fun α D r ↦ Disjoint (cyl D r) (K (F α))) (by
      intro α D r hD hext
      by_cases hsub : cyl D r ⊆ K (F α)
      · exact absurd ⟨F α, (bigAbove_cyl hD r).mono
          (subset_inter hsub hext.cyl_subset)⟩ hno
      obtain ⟨y, hy, I, hI⟩ := exists_cyl_disjoint (hKc (F α)) hsub
      exact ⟨D ∪ I, y, hD.union I.countable_toSet, ⟨subset_union_left, hy⟩, hI⟩)
  obtain ⟨f, hxf⟩ := mem_iUnion.1 (hcov hx₀)
  obtain ⟨α, hα⟩ := hF f
  obtain ⟨D, r, hdisj, hxD⟩ := hx α
  exact Set.disjoint_left.1 hdisj hxD (hKm f (F α) hα hxf)

/-- `S` meets every cylinder over a countable set refining `cyl D r`, that is, `S` is dense in
`cyl D r` for the `G_δ`-topology. -/
def GDense (S : Set (OmegaOne → Bool)) (D : Set OmegaOne) (r : OmegaOne → Bool) : Prop :=
  ∀ D' r', D'.Countable → Ext D r D' r' → (S ∩ cyl D' r').Nonempty

theorem GDense.ext {S : Set (OmegaOne → Bool)} {D D' : Set OmegaOne} {r r' : OmegaOne → Bool}
    (h : GDense S D r) (he : Ext D r D' r') : GDense S D' r' :=
  fun D'' r'' hc he' ↦ h D'' r'' hc (he.trans he')

omit hKc hKm hD₀ hcov in
/-- If `cubeK K (g ↾ n)` is `G_δ`-dense in a cylinder, some one-step extension is `G_δ`-dense in a
smaller cylinder. -/
theorem exists_gDense_succ {D : Set OmegaOne} {r : OmegaOne → Bool} (hD : D.Countable)
    (g : ℕ → ℕ) (n : ℕ) (h : GDense (cubeK K (pre g n)) D r) :
    ∃ k D' r', D'.Countable ∧ Ext D r D' r' ∧
      GDense (cubeK K (pre (Function.update g n k) (n + 1))) D' r' := by
  by_contra hno
  have hno' : ∀ k D' r', D'.Countable → Ext D r D' r' → ∃ D'' r'', D''.Countable ∧
      Ext D' r' D'' r'' ∧ cubeK K (pre (Function.update g n k) (n + 1)) ∩ cyl D'' r'' = ∅ := by
    intro k D' r' hc he
    by_contra hcon
    refine hno ⟨k, D', r', hc, he, fun D'' r'' hc'' he'' ↦ ?_⟩
    by_contra hne
    exact hcon ⟨D'', r'', hc'', he'', not_nonempty_iff_eq_empty.1 hne⟩
  -- A countable sequence of cylinders killing every extension.
  have hstep : ∀ (k : ℕ) (st : Set OmegaOne × (OmegaOne → Bool)),
      st.1.Countable ∧ Ext D r st.1 st.2 → ∃ st' : Set OmegaOne × (OmegaOne → Bool),
        (st'.1.Countable ∧ Ext D r st'.1 st'.2) ∧ (Ext st.1 st.2 st'.1 st'.2 ∧
          cubeK K (pre (Function.update g n k) (n + 1)) ∩ cyl st'.1 st'.2 = ∅) := by
    intro k st ⟨hc, he⟩
    obtain ⟨D'', r'', hc'', he'', hemp⟩ := hno' k st.1 st.2 hc he
    exact ⟨(D'', r''), ⟨hc'', he.trans he''⟩, he'', hemp⟩
  obtain ⟨s, hs0, hs⟩ := exists_seq_of_step _ _ (D, r) ⟨hD, Ext.refl D r⟩ hstep
  obtain ⟨Dω, rω, hDω, hext⟩ := exists_ext_of_chain (fun k ↦ (s k).1) (fun k ↦ (s k).2)
    (fun k ↦ (hs k).1.1) (fun k ↦ (hs k).2.1)
  obtain ⟨x, hxK, hxc⟩ := h Dω rω hDω (by simpa [hs0] using hext 0)
  rw [cubeK_pre_eq_iUnion] at hxK
  obtain ⟨k, hk⟩ := mem_iUnion.1 hxK
  have hx : x ∈ cubeK K (pre (Function.update g n k) (n + 1)) ∩
      cyl (s (k + 1)).1 (s (k + 1)).2 := ⟨hk, (hext (k + 1)).cyl_subset hxc⟩
  rw [(hs k).2.2] at hx
  exact hx

include hKm hD₀ hcov in
/-- **Case C** (`𝔟 > ℵ₁`): every family indexed by `ω₁` is bounded modulo finite sets. -/
theorem exists_bigAbove_caseC
    (hC : ∀ F : OmegaOne → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ α, F α ≤ᶠ[atTop] g) :
    ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  classical
  obtain ⟨e⟩ := nonempty_equiv_finset
  have hC' : ∀ H : Finset (OmegaOne × Bool) → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ p, H p ≤ᶠ[atTop] g := by
    intro H
    obtain ⟨g, hg⟩ := hC (H ∘ e.symm)
    exact ⟨g, fun p ↦ by simpa using hg (e p)⟩
  -- The tree argument.
  let St := (ℕ → ℕ) × Set OmegaOne × (OmegaOne → Bool)
  have h0 : GDense (cubeK K (pre 0 0)) D₀ r₀ := by
    intro D' r' _ he
    refine ⟨r', ?_, mem_cyl_self _ _⟩
    rw [cubeK_pre_zero]
    exact hcov (he.cyl_subset (mem_cyl_self _ _))
  have hstep : ∀ (n : ℕ) (st : St), (st.2.1.Countable ∧ Ext D₀ r₀ st.2.1 st.2.2 ∧
      GDense (cubeK K (pre st.1 n)) st.2.1 st.2.2) → ∃ st' : St,
        (st'.2.1.Countable ∧ Ext D₀ r₀ st'.2.1 st'.2.2 ∧
          GDense (cubeK K (pre st'.1 (n + 1))) st'.2.1 st'.2.2) ∧
        ((∀ i < n, st'.1 i = st.1 i) ∧ Ext st.2.1 st.2.2 st'.2.1 st'.2.2) := by
    rintro n ⟨g, D, r⟩ ⟨hD, he, hG⟩
    obtain ⟨k, D', r', hD', he', hG'⟩ := exists_gDense_succ hD g n hG
    exact ⟨(Function.update g n k, D', r'), ⟨hD', he.trans he', hG'⟩,
      fun i hi ↦ Function.update_of_ne hi.ne _ _, he'⟩
  obtain ⟨s, hs0, hs⟩ := exists_seq_of_step _ _ ((0 : ℕ → ℕ), D₀, r₀)
    ⟨hD₀, Ext.refl D₀ r₀, h0⟩ hstep
  obtain ⟨h, hh⟩ := exists_limit_of_stable (fun n ↦ (s n).1) fun n ↦ (hs n).2.1
  obtain ⟨D, r, hD, hext⟩ := exists_ext_of_chain (fun n ↦ (s n).2.1) (fun n ↦ (s n).2.2)
    (fun n ↦ (hs n).1.1) (fun n ↦ (hs n).2.2)
  have hG : ∀ n, GDense (cubeK K (pre h n)) D r := fun n ↦ by
    rw [← cubeK_pre_congr (hh n)]
    exact (hs n).1.2.2.ext (hext n)
  have he₀ : Ext D₀ r₀ D r := (hs 0).1.2.1.trans (hext 0)
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable hD
  -- Witnesses for each basic set above `δ`.
  have hwit : ∀ p : Finset (OmegaOne × Bool), (∀ α ∈ fstSet p, δ ≤ α) → ∀ n, ∃ f,
      Extends f (pre h n) ∧ (K f ∩ cyl D r ∩ box (fstSet p) (sndFun p)).Nonempty := by
    intro p hp n
    have he : Ext D r (D ∪ fstSet p) fun γ ↦ if γ ∈ D then r γ else sndFun p γ :=
      ⟨subset_union_left, fun γ hγ ↦ by simp [hγ]⟩
    obtain ⟨x, hxK, hxc⟩ := hG n _ _ (hD.union (fstSet p).countable_toSet) he
    obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 hxK
    refine ⟨f, hf, x, ⟨hxf, he.cyl_subset hxc⟩, fun α hα ↦ ?_⟩
    have hαD : α ∉ D := fun h' ↦ absurd (hp α hα) (not_le.2 (hδ α h'))
    simpa [hαD] using hxc α (Or.inr hα)
  choose F hFext hFne using hwit
  let H : Finset (OmegaOne × Bool) → ℕ → ℕ := fun p ↦
    if hp : ∀ α ∈ fstSet p, δ ≤ α then
      fun m ↦ max (h m) ((Finset.range (m + 1)).sup fun n ↦ F p hp n m)
    else 0
  obtain ⟨g, hg⟩ := hC' H
  refine ⟨g ⊔ h, δ, fun t v ht ↦ ?_⟩
  have hp : ∀ α ∈ fstSet (graphOn t v), δ ≤ α := by rw [fstSet_graphOn]; exact ht
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hg (graphOn t v))
  have hle : ∀ m, F _ hp N m ≤ (g ⊔ h) m := by
    intro m
    rcases lt_or_ge m N with hm | hm
    · rw [extends_pre_iff.1 (hFext _ hp N) m hm]
      exact le_sup_right
    · refine le_trans ?_ (le_sup_of_le_left (hN m hm))
      simp only [H, dite_eq_left_of_eq_true (eq_true hp)]
      exact le_max_of_le_right (Finset.le_sup (f := fun n ↦ F _ hp n m)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hm)))
  obtain ⟨x, ⟨hxK, hxc⟩, hxb⟩ := hFne _ hp N
  exact ⟨x, ⟨hKm _ _ hle hxK, he₀.cyl_subset hxc⟩, by rwa [box_graphOn] at hxb⟩

/-- **A theorem of Todorčević**, in a two-valued form of the statement for `𝔟 = ℵ₁` that Dow and
Hart cite from *Partition Problems in Topology*, Theorem 1.3 (the book was not consulted): if
some family indexed by `ω₁` is unbounded modulo finite sets, there is a family `T` of points of
`2^{ω₁}`, indexed by `ω₁`, such that every uncountable subfamily has a countable subfamily meeting
every basic open set supported above some `δ`. -/
def TodorcevicLemma : Prop :=
  (∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, ¬ F α ≤ᶠ[atTop] g) →
    ∃ T : OmegaOne → OmegaOne → Bool, ∀ A : Set OmegaOne, ¬ A.Countable →
      ∃ D ⊆ A, D.Countable ∧ ∃ δ : OmegaOne, ∀ (s : Finset OmegaOne) (v : OmegaOne → Bool),
        (∀ α ∈ s, δ ≤ α) → ∃ α ∈ D, T α ∈ box s v

/-- If no family indexed by `ω₁` dominates pointwise, then every such family (here indexed by the
finite subsets of `ω₁ × Bool`) is exceeded infinitely often by a single function. -/
theorem exists_frequently_lt (hA : ¬ ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α)
    (H : Finset (OmegaOne × Bool) → ℕ → ℕ) :
    ∃ g : ℕ → ℕ, ∀ p, ∃ᶠ n in atTop, H p n < g n := by
  by_contra hno
  apply hA
  obtain ⟨e⟩ := nonempty_equiv_finset
  obtain ⟨e2⟩ := nonempty_equiv_prod_nat
  refine ⟨fun α n ↦ max (H (e.symm (e2.symm α).1) n) (e2.symm α).2, fun g ↦ ?_⟩
  have : ∃ p, ∀ᶠ n in atTop, g n ≤ H p n := by
    by_contra h'
    exact hno ⟨g, fun p ↦ (Filter.not_eventually.1 fun hev ↦ h' ⟨p, hev⟩).mono
      fun n hn ↦ not_le.1 hn⟩
  obtain ⟨p, hp⟩ := this
  obtain ⟨N, hN⟩ := eventually_atTop.1 hp
  refine ⟨e2 (e p, (Finset.range N).sup g), fun n ↦ ?_⟩
  simp only [Equiv.symm_apply_apply]
  rcases lt_or_ge n N with hn | hn
  · exact le_max_of_le_right (Finset.le_sup (f := g) (Finset.mem_range.2 hn))
  · exact le_max_of_le_left (hN n hn)

include hKm hD₀ hcov in
/-- **Case B** (`𝔡 > 𝔟 = ℵ₁`), using `TodorcevicLemma`. -/
theorem exists_bigAbove_caseB (hA : ¬ ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α)
    (hC : ¬ ∀ F : OmegaOne → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ α, F α ≤ᶠ[atTop] g)
    (hT : TodorcevicLemma) : ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  classical
  obtain ⟨T, hT⟩ := hT (by
    by_contra h
    refine hC fun F ↦ ?_
    by_contra h'
    exact h ⟨F, fun g ↦ by
      by_contra h''
      exact h' ⟨g, fun α ↦ by by_contra h3; exact h'' ⟨α, h3⟩⟩⟩)
  -- Move the points of `T` into the cylinder.
  let T' : OmegaOne → OmegaOne → Bool := fun α γ ↦ if γ ∈ D₀ then r₀ γ else T α γ
  have hT'c : ∀ α, T' α ∈ cyl D₀ r₀ := fun α γ hγ ↦ by simp [T', hγ]
  -- A branch of the tree along which uncountably many points stay.
  let St := (ℕ → ℕ) × Set OmegaOne
  have hstep : ∀ (n : ℕ) (st : St), (¬ st.2.Countable ∧
      ∀ α ∈ st.2, T' α ∈ cubeK K (pre st.1 n)) → ∃ st' : St, (¬ st'.2.Countable ∧
        ∀ α ∈ st'.2, T' α ∈ cubeK K (pre st'.1 (n + 1))) ∧ ∀ i < n, st'.1 i = st.1 i := by
    rintro n ⟨g, A⟩ ⟨hA, hAK⟩
    have hsub : A ⊆ ⋃ k, {α ∈ A | T' α ∈ cubeK K (pre (Function.update g n k) (n + 1))} := by
      intro α hα
      have := hAK α hα
      rw [cubeK_pre_eq_iUnion] at this
      obtain ⟨k, hk⟩ := mem_iUnion.1 this
      exact mem_iUnion.2 ⟨k, hα, hk⟩
    obtain ⟨k, hk⟩ : ∃ k, ¬ {α ∈ A | T' α ∈
        cubeK K (pre (Function.update g n k) (n + 1))}.Countable := by
      by_contra h
      push Not at h
      exact hA ((countable_iUnion h).mono hsub)
    exact ⟨(Function.update g n k, _), ⟨hk, fun α hα ↦ hα.2⟩,
      fun i hi ↦ Function.update_of_ne hi.ne _ _⟩
  obtain ⟨s, -, hs⟩ := exists_seq_of_step _ _ ((0 : ℕ → ℕ), (univ : Set OmegaOne))
    ⟨not_countable_univ, fun α _ ↦ by rw [cubeK_pre_zero]; exact hcov (hT'c α)⟩ hstep
  obtain ⟨h, hh⟩ := exists_limit_of_stable (fun n ↦ (s n).1) fun n ↦ (hs n).2
  have hAK : ∀ n, ∀ α ∈ (s n).2, T' α ∈ cubeK K (pre h n) := fun n α hα ↦ by
    rw [← cubeK_pre_congr (hh n)]
    exact (hs n).1.2 α hα
  -- Countable dense pieces of each level.
  choose E hEA hEc δ' hδ' using fun n ↦ hT (s n).2 (hs n).1.1
  have hEne : ∀ n, (E n).Nonempty := fun n ↦ by
    obtain ⟨α, hα, -⟩ := hδ' n ∅ (fun _ ↦ false) (by simp)
    exact ⟨α, hα⟩
  choose d hd using fun n ↦ (hEc n).exists_eq_range (hEne n)
  obtain ⟨δ, hδ⟩ := exists_forall_lt_of_countable ((countable_range δ').union hD₀)
  have hfind : ∀ p : Finset (OmegaOne × Bool), (∀ α ∈ fstSet p, δ ≤ α) → ∀ n, ∃ m,
      T (d n m) ∈ box (fstSet p) (sndFun p) := by
    intro p hp n
    obtain ⟨α, hα, hαb⟩ := hδ' n (fstSet p) (sndFun p) fun β hβ ↦
      (hδ _ (Or.inl (mem_range_self n))).le.trans (hp β hβ)
    rw [hd n] at hα
    obtain ⟨m, rfl⟩ := hα
    exact ⟨m, hαb⟩
  let H : Finset (OmegaOne × Bool) → ℕ → ℕ := fun p n ↦
    if hp : ∀ α ∈ fstSet p, δ ≤ α then Nat.find (hfind p hp n) else 0
  obtain ⟨g, hg⟩ := exists_frequently_lt hA H
  -- One function covering the chosen finite pieces.
  have hmem : ∀ n m, ∃ f, Extends f (pre h n) ∧ T' (d n m) ∈ K f := by
    intro n m
    have : d n m ∈ (s n).2 := hEA n (by rw [hd n]; exact mem_range_self m)
    obtain ⟨f, hf, hfK⟩ := mem_iUnion₂.1 (hAK n _ this)
    exact ⟨f, hf, hfK⟩
  choose Fnm hFext hFK using hmem
  let G : ℕ → ℕ → ℕ := fun n i ↦
    if i < n then h i else (Finset.range (g n)).sup fun m ↦ Fnm n m i
  have hFG : ∀ n m, m < g n → ∀ i, Fnm n m i ≤ G n i := by
    intro n m hm i
    simp only [G]
    split_ifs with hi
    · exact (extends_pre_iff.1 (hFext n m) i hi).le
    · exact Finset.le_sup (f := fun m ↦ Fnm n m i) (Finset.mem_range.2 hm)
  let f : ℕ → ℕ := fun i ↦ max (h i) ((Finset.range (i + 1)).sup fun n ↦ G n i)
  have hGf : ∀ n i, G n i ≤ f i := by
    intro n i
    rcases lt_or_ge i n with hi | hi
    · simp only [G, hi, ite_true]
      exact le_max_left _ _
    · exact le_max_of_le_right (Finset.le_sup (f := fun n ↦ G n i)
        (Finset.mem_range.2 (Nat.lt_succ_of_le hi)))
  refine ⟨f, δ, fun t v ht ↦ ?_⟩
  have hp : ∀ α ∈ fstSet (graphOn t v), δ ≤ α := by rw [fstSet_graphOn]; exact ht
  obtain ⟨n, hn⟩ := (hg (graphOn t v)).exists
  have hHn : H (graphOn t v) n = Nat.find (hfind _ hp n) := by
    simp only [H, dite_eq_left_of_eq_true (eq_true hp)]
  set m := H (graphOn t v) n with hm
  have hTb : T (d n m) ∈ box t v := by
    rw [← box_graphOn, hHn]
    exact Nat.find_spec (hfind _ hp n)
  refine ⟨T' (d n m), ⟨hKm _ _ (fun i ↦ (hFG n m hn i).trans (hGf n i)) (hFK n m), hT'c _⟩,
    fun α hα ↦ ?_⟩
  have hαD : α ∉ D₀ := fun h' ↦ absurd (ht α hα) (not_le.2 (hδ α (Or.inr h')))
  simp only [T', hαD, ite_false]
  exact hTb α hα

include hKc hKm hD₀ hcov in
/-- **The covering lemma of Dow and Hart**, given `TodorcevicLemma`: a monotone family of closed
sets covering a cylinder over a countable set has a member whose trace on the cylinder is big. -/
theorem exists_bigAbove_of_todorcevic (hT : TodorcevicLemma) :
    ∃ f, BigAbove (K f ∩ cyl D₀ r₀) := by
  by_cases hA : ∃ F : OmegaOne → ℕ → ℕ, ∀ g : ℕ → ℕ, ∃ α, g ≤ F α
  · exact exists_bigAbove_caseA hKc hKm hD₀ hcov hA
  by_cases hC : ∀ F : OmegaOne → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ α, F α ≤ᶠ[atTop] g
  · exact exists_bigAbove_caseC hKm hD₀ hcov hC
  · exact exists_bigAbove_caseB hKm hD₀ hcov hA hC hT

/-- Given `TodorcevicLemma`, `ω₁` has the covering property used in Dow and Hart's
recursion. -/
theorem bigCoverProperty_of_todorcevic (hT : TodorcevicLemma) : BigCoverProperty OmegaOne := by
  intro X _ _ _ φ hφ Y hY C hCc hCm hYC
  obtain ⟨D, hD, r, hDr⟩ := exists_cyl_subset_image hφ hY
  have hKc : ∀ f, IsClosed (φ '' (Y ∩ C f)) := fun f ↦
    ((hY.1.inter (hCc f)).isCompact.image hφ).isClosed
  have hKm : ∀ f g : ℕ → ℕ, (∀ n, f n ≤ g n) → φ '' (Y ∩ C f) ⊆ φ '' (Y ∩ C g) :=
    fun f g h ↦ image_mono (inter_subset_inter_right _ (hCm f g h))
  have hcov : cyl D r ⊆ ⋃ f, φ '' (Y ∩ C f) := by
    intro x hx
    obtain ⟨y, hy, rfl⟩ := hDr hx
    obtain ⟨f, hf⟩ := mem_iUnion.1 (hYC hy)
    exact mem_iUnion.2 ⟨f, y, ⟨hy, hf⟩, rfl⟩
  obtain ⟨f, δ, hδ⟩ := exists_bigAbove_of_todorcevic hKc hKm hD hcov hT
  refine ⟨f, hY.1.inter (hCc f), δ, fun s v hs ↦ ?_⟩
  obtain ⟨x, ⟨⟨y, hy, rfl⟩, -⟩, hxb⟩ := hδ s v hs
  exact ⟨y, hy, hxb⟩

/-- **Dow and Hart's theorem, from its ingredients**: the catalogue statement follows from the
reduction of Dow and Guerrero Sánchez and `TodorcevicLemma`. -/
theorem proved_of_reduction_of_todorcevic (hR : ReductionToCantorCube) (hT : TodorcevicLemma) :
    OpenProblems.RecentProgress3Part1.CompactOffDiagonalDominatedByIrrationalsMetrizable :=
  proved_of_reduction_of_bigCover hR (bigCoverProperty_of_todorcevic hT)

end TopologyByExample.OpenProblems.Solutions.TbeOp1090
