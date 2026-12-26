/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Sequentially quotient and pseudo-sequence-covering images of locally separable metric spaces

There is a Hausdorff space that is the image of a locally separable metric space under a
sequentially quotient map with separable fibres, but not under a pseudo-sequence-covering map with
separable fibres. This answers Question 4.5 in the survey of S. Lin and J. Zhang on point-countable
covers.

The limit points of the space are the sequences `b` of points of the Cantor set `A`, and the other
points are the triples `(n, a, d)` with `a ∈ A` and `d` a finite binary sequence. A neighbourhood
of `b` contains, for some `m`, the points `(n, a, d)` for which `d` codes the first `m` binary
digits of `b`, and `a = b n` if `n < m`. So the points `(n, b n, d)` with `d` an initial segment of
the code of `b` form one sequence converging to `b`. A compact set covering this sequence meets
only finitely many separable pieces of the domain, so one piece serves two columns `n < n'`. A
diagonal choice of the terms of `b` shows that for some `n < n'` and `d` uncountably many values of
`b n'` occur with the same `b 0, …, b (n' - 1)`; as the point `(n, b n, d)` lies in the image of
countably many pieces only, one piece serves uncountably many values `b n'`, which is impossible in
a second countable space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ColumnSequences

open SpmAndArxivSurveys

/-! ### Codes -/

/-- The Cantor set. -/
private abbrev A : Type := ℕ → Bool

/-- The sequences of points of the Cantor set. -/
private abbrev L : Type := ℕ → A

/-- The finite binary sequences. -/
private abbrev D : Type := Σ n : ℕ, Fin n → Bool

/-- The binary digits of a sequence of points of the Cantor set. -/
private def flat (b : L) (i : ℕ) : Bool := b i.unpair.1 i.unpair.2

private theorem flat_injective : Function.Injective flat := by
  intro b c h
  funext n i
  have := congrFun h (Nat.pair n i)
  simpa [flat] using this

/-- The finite sequence `d` extends the first `m` digits of `b`. -/
private def Pre (b : L) (m : ℕ) (d : D) : Prop :=
  m ≤ d.1 ∧ ∀ j : Fin d.1, j.val < m → d.2 j = flat b j

private theorem Pre.mono {b : L} {m n : ℕ} {d : D} (h : Pre b n d) (hmn : m ≤ n) : Pre b m d :=
  ⟨hmn.trans h.1, fun j hj ↦ h.2 j (hj.trans_le hmn)⟩

/-- The first `n` digits of `b`. -/
private def seg (b : L) (n : ℕ) : D := ⟨n, fun i ↦ flat b i⟩

private theorem pre_seg (b : L) {m n : ℕ} (h : m ≤ n) : Pre b m (seg b n) := ⟨h, fun _ _ ↦ rfl⟩

/-- A digit as a positive number. -/
private def dig (x : Bool) : ℕ := if x then 1 else 2

private theorem dig_injective : Function.Injective dig := by decide

private theorem dig_ne_zero (x : Bool) : dig x ≠ 0 := by cases x <;> decide

/-- The code of a finite sequence, continued by zeros. -/
private def codeD (d : D) (i : ℕ) : ℕ := if h : i < d.1 then dig (d.2 ⟨i, h⟩) else 0

/-- The code of an infinite sequence. -/
private def codeL (b : L) (i : ℕ) : ℕ := dig (flat b i)

private theorem codeD_agree {d e : D} (h : ∀ i ≤ d.1, codeD e i = codeD d i) : e = d := by
  obtain ⟨k, d⟩ := d
  obtain ⟨l, e⟩ := e
  have hkl : k = l := by
    rcases lt_trichotomy k l with hl | hl | hl
    · have := h k le_rfl
      simp only [codeD, hl, lt_irrefl, dite_true, dite_false] at this
      exact absurd this (dig_ne_zero _)
    · exact hl
    · have := h l hl.le
      simp only [codeD, hl, lt_irrefl, dite_true, dite_false] at this
      exact absurd this.symm (dig_ne_zero _)
  subst hkl
  congr 1
  funext i
  have := h i i.isLt.le
  simp only [codeD, i.isLt, dite_true] at this
  exact dig_injective this

private theorem codeL_ne {d : D} {b : L} : ¬ ∀ i ≤ d.1, codeL b i = codeD d i := fun h ↦ by
  have := h d.1 le_rfl
  simp only [codeD, lt_irrefl, dite_false] at this
  exact dig_ne_zero _ this

private theorem codeL_injective : Function.Injective codeL := fun _ _ h ↦
  flat_injective (funext fun i ↦ dig_injective (congrFun h i))

private theorem pre_iff {b : L} {m : ℕ} {d : D} :
    Pre b m d ↔ ∀ i < m, codeD d i = codeL b i := by
  constructor
  · intro h i hi
    have hi' := hi.trans_le h.1
    simp only [codeD, hi', dite_true]
    exact congrArg dig (h.2 ⟨i, hi'⟩ hi)
  · intro h
    have hm : m ≤ d.1 := by
      by_contra hlt
      have := h d.1 (not_le.mp hlt)
      simp only [codeD, lt_irrefl, dite_false] at this
      exact dig_ne_zero _ this.symm
    refine ⟨hm, fun j hj ↦ ?_⟩
    have := h j hj
    simp only [codeD, j.isLt, dite_true] at this
    exact dig_injective this

/-! ### The space -/

/-- The points of the space. -/
private inductive X : Type
  | dot (n : ℕ) (a : A) (d : D)
  | lim (b : L)

private instance : TopologicalSpace X where
  IsOpen U := (∀ n d, IsOpen {a | X.dot n a d ∈ U}) ∧ ∀ b, X.lim b ∈ U → ∃ m,
    (∀ c : L, (∀ i < m, flat c i = flat b i) → X.lim c ∈ U) ∧
    ∀ n a d, Pre b m d → (n < m → a = b n) → X.dot n a d ∈ U
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ ↦ trivial, fun _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n d ↦ (hU.1 n d).inter (hV.1 n d), fun b hb ↦ ?_⟩
    obtain ⟨m, h1, h2⟩ := hU.2 b hb.1
    obtain ⟨m', h1', h2'⟩ := hV.2 b hb.2
    exact ⟨max m m', fun c hc ↦ ⟨h1 c fun i hi ↦ hc i (lt_max_of_lt_left hi),
      h1' c fun i hi ↦ hc i (lt_max_of_lt_right hi)⟩, fun n a d hd ha ↦
      ⟨h2 n a d (hd.mono (le_max_left _ _)) fun h ↦ ha (lt_max_of_lt_left h),
        h2' n a d (hd.mono (le_max_right _ _)) fun h ↦ ha (lt_max_of_lt_right h)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n d ↦ ?_, ?_⟩
    · have : {a | X.dot n a d ∈ ⋃₀ S} = ⋃ U ∈ S, {a | X.dot n a d ∈ U} := by
        ext a
        simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n d
    · rintro b ⟨U, hU, hb⟩
      obtain ⟨m, h1, h2⟩ := (hS U hU).2 b hb
      exact ⟨m, fun c hc ↦ ⟨U, hU, h1 c hc⟩, fun n a d hd ha ↦ ⟨U, hU, h2 n a d hd ha⟩⟩

private theorem isOpen_X {U : Set X} : IsOpen U ↔ (∀ n d, IsOpen {a | X.dot n a d ∈ U}) ∧
    ∀ b, X.lim b ∈ U → ∃ m, (∀ c : L, (∀ i < m, flat c i = flat b i) → X.lim c ∈ U) ∧
      ∀ n a d, Pre b m d → (n < m → a = b n) → X.dot n a d ∈ U := Iff.rfl

/-- The points that agree with `b` in the first `m` digits. -/
private def H (b : L) (m : ℕ) : Set X :=
  {x | (∃ c, x = X.lim c ∧ ∀ i < m, flat c i = flat b i) ∨ ∃ n a d, x = X.dot n a d ∧ Pre b m d}

private theorem lim_mem_H {b c : L} {m : ℕ} :
    X.lim c ∈ H b m ↔ ∀ i < m, flat c i = flat b i := by simp [H]

private theorem dot_mem_H {b : L} {m n : ℕ} {a : A} {d : D} :
    X.dot n a d ∈ H b m ↔ Pre b m d := by
  constructor
  · rintro (⟨c, h, -⟩ | ⟨n, a, d, h, hd⟩)
    · cases h
    · cases h
      exact hd
  · exact fun h ↦ Or.inr ⟨n, a, d, rfl, h⟩

private theorem pre_congr {b c : L} {m : ℕ} (h : ∀ i < m, flat c i = flat b i) {d : D} :
    Pre c m d ↔ Pre b m d :=
  and_congr_right fun _ ↦ forall₂_congr fun j hj ↦ by rw [h j hj]

private theorem isClopen_H (b : L) (m : ℕ) : IsClopen (H b m) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_X.mpr ⟨fun n d ↦ ?_, fun c hc ↦ ⟨m, ?_, ?_⟩⟩),
    isOpen_X.mpr ⟨fun n d ↦ ?_, fun c hc ↦ ⟨m, ?_, ?_⟩⟩⟩
  · by_cases hd : Pre b m d
    · convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun a ha ↦ ha (dot_mem_H.mpr hd)
    · convert isOpen_univ using 1
      exact eq_univ_of_forall fun a ha ↦ hd (dot_mem_H.mp ha)
  · intro e he h
    exact hc (lim_mem_H.mpr fun i hi ↦ (he i hi).symm.trans (lim_mem_H.mp h i hi))
  · intro n a d hd _ h
    refine hc (lim_mem_H.mpr fun i hi ↦ ?_)
    exact (hd.2 ⟨i, hi.trans_le hd.1⟩ hi).symm.trans ((dot_mem_H.mp h).2 ⟨i, hi.trans_le hd.1⟩ hi)
  · by_cases hd : Pre b m d
    · convert isOpen_univ using 1
      exact eq_univ_of_forall fun a ↦ dot_mem_H.mpr hd
    · convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun a ha ↦ hd (dot_mem_H.mp ha)
  · intro e he
    exact lim_mem_H.mpr fun i hi ↦ (he i hi).trans (lim_mem_H.mp hc i hi)
  · intro n a d hd _
    exact dot_mem_H.mpr ((pre_congr (lim_mem_H.mp hc)).mp hd)

/-- The points `(n, a, d)` with `a ∈ O`. -/
private def slab (n : ℕ) (d : D) (O : Set A) : Set X := (fun a ↦ X.dot n a d) '' O

private theorem dot_mem_slab {n n' : ℕ} {d d' : D} {O : Set A} {a : A} :
    X.dot n' a d' ∈ slab n d O ↔ n' = n ∧ d' = d ∧ a ∈ O := by
  constructor
  · rintro ⟨c, hc, h⟩
    cases h
    exact ⟨rfl, rfl, hc⟩
  · rintro ⟨rfl, rfl, h⟩
    exact ⟨a, h, rfl⟩

private theorem isOpen_slab (n : ℕ) (d : D) {O : Set A} (hO : IsOpen O) :
    IsOpen (slab n d O) := by
  refine isOpen_X.mpr ⟨fun n' d' ↦ ?_, ?_⟩
  · by_cases h : n' = n ∧ d' = d
    · convert hO using 1
      ext a
      exact dot_mem_slab.trans ⟨fun h ↦ h.2.2, fun h' ↦ ⟨h.1, h.2, h'⟩⟩
    · convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun a ha ↦
        h ⟨(dot_mem_slab.mp ha).1, (dot_mem_slab.mp ha).2.1⟩
  · rintro b ⟨a, -, h⟩
    cases h

private theorem isOpen_compl_slab (n : ℕ) (d : D) : IsOpen (slab n d univ)ᶜ := by
  refine isOpen_X.mpr ⟨fun n' d' ↦ ?_, fun b _ ↦ ⟨d.1 + 1, ?_, ?_⟩⟩
  · by_cases h : n' = n ∧ d' = d
    · convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun a ha ↦ ha (dot_mem_slab.mpr ⟨h.1, h.2, trivial⟩)
    · convert isOpen_univ using 1
      exact eq_univ_of_forall fun a ha ↦
        h ⟨(dot_mem_slab.mp ha).1, (dot_mem_slab.mp ha).2.1⟩
  · rintro c - ⟨a, -, h⟩
    cases h
  · intro n' a d' hd' _ h
    obtain ⟨-, rfl, -⟩ := dot_mem_slab.mp h
    exact absurd hd'.1 (by omega)

private instance : T2Space X := by
  have key (n : ℕ) (a : A) (d : D) (z : X) (hne : X.dot n a d ≠ z) :
      ∃ u v : Set X, IsOpen u ∧ IsOpen v ∧ X.dot n a d ∈ u ∧ z ∈ v ∧ Disjoint u v := by
    by_cases hz : z ∈ slab n d univ
    · obtain ⟨c, -, rfl⟩ := hz
      have hac : a ≠ c := fun h ↦ hne (by rw [h])
      obtain ⟨O, O', hO, hO', ha, hc, hd⟩ := t2_separation hac
      refine ⟨slab n d O, slab n d O', isOpen_slab n d hO, isOpen_slab n d hO', ⟨a, ha, rfl⟩,
        ⟨c, hc, rfl⟩, ?_⟩
      refine disjoint_left.mpr ?_
      rintro _ ⟨e, he, rfl⟩ h
      exact disjoint_left.mp hd he (dot_mem_slab.mp h).2.2
    · exact ⟨_, _, isOpen_slab n d isOpen_univ, isOpen_compl_slab n d, ⟨a, trivial, rfl⟩, hz,
        disjoint_compl_right⟩
  refine ⟨?_⟩
  rintro (⟨n, a, d⟩ | b) z hne
  · exact key n a d z hne
  · rcases z with ⟨n, a, d⟩ | c
    · obtain ⟨u, v, hu, hv, h1, h2, h3⟩ := key n a d _ hne.symm
      exact ⟨v, u, hv, hu, h2, h1, h3.symm⟩
    · have hbc : flat c ≠ flat b := fun h ↦ hne (by rw [flat_injective h])
      obtain ⟨i, hi⟩ := Function.ne_iff.mp hbc
      exact ⟨H b (i + 1), (H b (i + 1))ᶜ, (isClopen_H _ _).isOpen, (isClopen_H _ _).compl.isOpen,
        lim_mem_H.mpr fun _ _ ↦ rfl, fun h ↦ hi (lim_mem_H.mp h i (Nat.lt_succ_self i)),
        disjoint_compl_right⟩

/-- In a sequence of points of column `n` converging to `b`, some point has the coordinate
`b n`. -/
private theorem exists_eq_of_tendsto {n : ℕ} {a : ℕ → A} {d : ℕ → D} {b : L}
    (h : Tendsto (fun k ↦ X.dot n (a k) (d k)) atTop (𝓝 (X.lim b))) : ∃ k, a k = b n := by
  by_contra! hno
  have hpre (m : ℕ) : ∃ N, ∀ k, N ≤ k → Pre b m (d k) := eventually_atTop.mp <|
    (h.eventually ((isClopen_H b m).isOpen.mem_nhds (lim_mem_H.mpr fun _ _ ↦ rfl))).mono
      fun k hk ↦ dot_mem_H.mp hk
  let C : Set X := range fun k ↦ X.dot n (a k) (d k)
  have hC : IsClosed C := by
    refine isOpen_compl_iff.mp (isOpen_X.mpr ⟨fun n' e ↦ ?_, fun c _ ↦ ?_⟩)
    · obtain ⟨N, hN⟩ := hpre (e.1 + 1)
      have hfin : {x | X.dot n' x e ∈ C}.Finite := by
        refine ((finite_Iio N).image a).subset ?_
        rintro x ⟨k, hk⟩
        have h1 : d k = e := by
          injection hk
        have h2 : a k = x := by
          injection hk
        refine ⟨k, ?_, h2⟩
        by_contra hlt
        have := (hN k (not_lt.mp hlt)).1
        rw [h1] at this
        omega
      exact hfin.isClosed.isOpen_compl
    · have hlimC (e : L) : X.lim e ∉ C := by
        rintro ⟨k, hk⟩
        cases hk
      by_cases hcb : c = b
      · subst hcb
        refine ⟨n + 1, fun e _ ↦ hlimC e, ?_⟩
        rintro n' x e - hx ⟨k, hk⟩
        injection hk with h1 h2 h3
        subst h1
        exact hno k (h2.trans (hx (Nat.lt_succ_self _)))
      · obtain ⟨i, hi⟩ := Function.ne_iff.mp fun h ↦ hcb (flat_injective h)
        obtain ⟨N, hN⟩ := hpre (i + 1)
        refine ⟨max (i + 1) ((Finset.range N).sup (fun k ↦ (d k).1) + 1), fun e _ ↦ hlimC e, ?_⟩
        rintro n' x e he - ⟨k, hk⟩
        injection hk with h1 h2 h3
        subst h3
        rcases Nat.lt_or_ge k N with hkN | hkN
        · have h4 := (he.mono (le_max_right _ _)).1
          have h5 : (d k).1 ≤ _ :=
            Finset.le_sup (f := fun k ↦ (d k).1) (Finset.mem_range.mpr hkN)
          omega
        · have h4 := hN k hkN
          have h5 := he.mono (le_max_left (i + 1) _)
          exact hi ((h5.2 ⟨i, h5.1⟩ (Nat.lt_succ_self i)).symm.trans
            (h4.2 ⟨i, h5.1⟩ (Nat.lt_succ_self i)))
  obtain ⟨k, hk⟩ := hC.mem_of_tendsto h (Eventually.of_forall fun k ↦ mem_range_self k)
  cases hk

/-! ### The space is not a pseudo-sequence-covering `s`-image -/

/-- A sequence each of whose terms is chosen from the earlier ones. -/
private noncomputable def diag (c : ℕ → L → A) : L := fun i ↦
  c i fun j ↦ if _h : j < i then diag c j else fun _ ↦ false
termination_by i => i

section

variable {N : Type} [MetricSpace N] {g : N → X} {v : N → Set N}

/-- One piece serves the columns `n` and `n'` for the limit point `b`, and `d` is a witness for
the column `n`. -/
private def Serves (g : N → X) (v : N → Set N) (b : L) (n n' : ℕ) (d : D) (γ : N) : Prop :=
  X.dot n (b n) d ∈ g '' v γ ∧
    ∃ z ∈ v γ, g z = X.lim b ∧ z ∈ closure (g ⁻¹' range (X.dot n' (b n')))

private theorem exists_serves (hg : IsPseudoSequenceCoveringMap g) (hvo : ∀ γ, IsOpen (v γ))
    (hvc : ⋃ γ, v γ = univ) (b : L) : ∃ n n', n < n' ∧ ∃ d γ, Serves g v b n n' d γ := by
  obtain ⟨hgc, -, hcov⟩ := hg
  let y (j : ℕ) : X := X.dot j.unpair.1 (b j.unpair.1) (seg b j)
  have hy : Tendsto y atTop (𝓝 (X.lim b)) := by
    refine tendsto_nhds.mpr fun U hU hb ↦ ?_
    obtain ⟨m, -, hm⟩ := (isOpen_X.mp hU).2 b hb
    exact (eventually_ge_atTop m).mono fun j hj ↦ hm _ _ _ (pre_seg b hj) fun _ ↦ rfl
  obtain ⟨K, hK, hKy⟩ := hcov y _ hy
  have hcol (n : ℕ) : ∃ z ∈ K, g z = X.lim b ∧
      z ∈ closure (g ⁻¹' range fun j ↦ X.dot n (b n) (seg b j)) := by
    have h1 (k : ℕ) : ∃ w ∈ K, g w = y (Nat.pair n k) := by
      have : y (Nat.pair n k) ∈ g '' K := hKy ▸ Or.inl (mem_range_self _)
      exact this
    choose w hwK hw using h1
    obtain ⟨z, hz, φ, hφ, hlim⟩ := hK.tendsto_subseq hwK
    refine ⟨z, hz, ?_, mem_closure_of_tendsto hlim (Eventually.of_forall fun k ↦ ?_)⟩
    · refine tendsto_nhds_unique ((hgc.tendsto z).comp hlim) ?_
      have h2 : Tendsto (fun k ↦ Nat.pair n (φ k)) atTop atTop :=
        tendsto_atTop_mono (fun k ↦ (hφ.id_le k).trans (Nat.right_le_pair n _)) tendsto_id
      refine (hy.comp h2).congr fun k ↦ (hw (φ k)).symm
    · refine ⟨Nat.pair n (φ k), ?_⟩
      change _ = g (w (φ k))
      rw [hw]
      simp [y]
  choose z hzK hzb hzc using hcol
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover v hvo (hvc ▸ subset_univ K)
  have hγ (n : ℕ) : ∃ γ : T, z n ∈ v γ := by
    obtain ⟨γ, h, hz⟩ := mem_iUnion₂.mp (hT (hzK n))
    exact ⟨⟨γ, h⟩, hz⟩
  choose γ hγ using hγ
  have key (n n' : ℕ) (hlt : n < n') (h : γ n = γ n') :
      ∃ n n', n < n' ∧ ∃ d γ, Serves g v b n n' d γ := by
    obtain ⟨w, hwv, j, hj⟩ := mem_closure_iff.mp (hzc n) _ (hvo _) (hγ n)
    refine ⟨n, n', hlt, seg b j, γ n, ⟨w, hwv, hj.symm⟩, z n', h ▸ hγ n', hzb n',
      closure_mono (preimage_mono ?_) (hzc n')⟩
    rintro _ ⟨k, rfl⟩
    exact ⟨_, rfl⟩
  obtain ⟨n, n', hne, h⟩ := Finite.exists_ne_map_eq_of_infinite γ
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact key n n' hlt h
  · exact key n' n hlt h.symm

private theorem not_countable_A : ¬ (univ : Set A).Countable := fun h ↦ by
  have h1 : Cardinal.mk A = Cardinal.continuum := by simp
  have h2 : Cardinal.mk A ≤ Cardinal.aleph0 := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr h
  exact absurd (h1 ▸ h2) Cardinal.aleph0_lt_continuum.not_ge

/-- For some `n < n'` and `d` uncountably many values `b n'` occur for the same earlier terms. -/
private theorem exists_uncountable (S : L → ℕ → ℕ → D → Prop)
    (hS : ∀ b, ∃ n n', n < n' ∧ ∃ d, S b n n' d) :
    ∃ n n' d, n < n' ∧ ∃ b₀ : L,
      ¬ {a | ∃ b : L, (∀ i < n', b i = b₀ i) ∧ b n' = a ∧ S b n n' d}.Countable := by
  by_contra! hno
  have hbad (i : ℕ) (b₀ : L) : ∃ a, ∀ n d, n < i →
      a ∉ {a | ∃ b : L, (∀ j < i, b j = b₀ j) ∧ b i = a ∧ S b n i d} := by
    have hc : (⋃ n : Iio i, ⋃ d : D,
        {a | ∃ b : L, (∀ j < i, b j = b₀ j) ∧ b i = a ∧ S b n i d}).Countable :=
      countable_iUnion fun n ↦ countable_iUnion fun d ↦ hno n i d n.property b₀
    obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp fun h ↦ not_countable_A (h ▸ hc)
    exact ⟨a, fun n d hn h ↦ ha (mem_iUnion.mpr ⟨⟨n, hn⟩, mem_iUnion.mpr ⟨d, h⟩⟩)⟩
  choose c hc using hbad
  obtain ⟨n, n', hlt, d, hd⟩ := hS (diag c)
  refine hc n' (fun j ↦ if _h : j < n' then diag c j else fun _ ↦ false) n d hlt
    ⟨diag c, fun i hi ↦ ?_, ?_, hd⟩
  · rw [dite_eq_left hi]
  · rw [diag]

private theorem no_model (hN : IsLocallySeparable N) (hg : IsPseudoSequenceCoveringMap g)
    (hs : ∀ x, SeparableSpace (g ⁻¹' {x} : Set N)) : False := by
  choose U hU hxU hsep using hN
  obtain ⟨v, hvo, hvc, hvf, hvU⟩ := precise_refinement U hU
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hxU x⟩)
  have hvs (a : N) : IsSeparable (v a) :=
    have := hsep a
    (IsSeparable.of_subtype (U a)).mono (hvU a)
  have hLc (x : X) : {a | x ∈ g '' v a}.Countable := by
    have := hs x
    obtain ⟨c, hcs, hc, hd⟩ := (IsSeparable.of_subtype (g ⁻¹' {x})).exists_countable_dense_subset
    refine (hc.biUnion fun z _ ↦ (hvf.point_finite z).countable).mono ?_
    rintro a ⟨z, hz, hzx⟩
    obtain ⟨w, hwv, hwc⟩ := mem_closure_iff.mp (hd (show z ∈ g ⁻¹' {x} from hzx)) _ (hvo a) hz
    exact mem_biUnion hwc hwv
  obtain ⟨n, n', d, hlt, b₀, hunc⟩ := exists_uncountable
    (fun b n n' d ↦ ∃ γ, Serves g v b n n' d γ) (exists_serves hg hvo hvc)
  let S : Set A := {a | ∃ b : L, (∀ i < n', b i = b₀ i) ∧ b n' = a ∧ ∃ γ, Serves g v b n n' d γ}
  have hS (a : S) : ∃ b : L, (∀ i < n', b i = b₀ i) ∧ b n' = a ∧ ∃ γ, Serves g v b n n' d γ :=
    a.property
  choose b hb hba e he using hS
  -- uncountably many values with the same piece
  obtain ⟨e₀, he₀⟩ : ∃ e₀, ¬ (e ⁻¹' {e₀}).Countable := by
    by_contra! hall
    have : (univ : Set S).Countable := by
      refine ((hLc (X.dot n (b₀ n) d)).biUnion fun x _ ↦ hall x).mono fun a _ ↦
        mem_biUnion ?_ rfl
      have := (he a).1
      rwa [hb a n hlt] at this
    exact hunc (countable_coe_iff.mp (countable_univ_iff.mp this))
  have he2 (a : S) := (he a).2
  choose z hzv hzb hzc using he2
  have hO (a : S) : ∃ O : Set N, IsOpen O ∧ z a ∈ O ∧
      ∀ w ∈ O, ∀ x k, g w = X.dot n' x k → x = a := by
    by_contra! hno
    have hball (k : ℕ) := hno (Metric.ball (z a) (1 / (k + 1))) Metric.isOpen_ball
      (Metric.mem_ball_self Nat.one_div_pos_of_nat)
    choose w hw x k hwx hx using hball
    have hwz : Tendsto w atTop (𝓝 (z a)) := by
      rw [tendsto_iff_dist_tendsto_zero]
      exact squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ (Metric.mem_ball.mp (hw k)).le)
        tendsto_one_div_add_atTop_nhds_zero_nat
    have h1 := (hg.1.tendsto (z a)).comp hwz
    rw [hzb a] at h1
    obtain ⟨j, hj⟩ := exists_eq_of_tendsto (h1.congr hwx)
    exact hx j (hj.trans (hba a))
  choose O hOo hzO hOx using hO
  have : SeparableSpace (v e₀) := (hvs e₀).separableSpace
  have : SecondCountableTopology (v e₀) := UniformSpace.secondCountable_of_separable _
  have hbas (a : e ⁻¹' {e₀}) : ∃ B ∈ countableBasis (v e₀),
      ∃ h : z a ∈ v e₀, (⟨z a, h⟩ : v e₀) ∈ B ∧ B ⊆ Subtype.val ⁻¹' O a := by
    have h : z a ∈ v e₀ := by
      have := hzv a
      rwa [show e a = e₀ from a.property] at this
    obtain ⟨B, hB, h1, h2⟩ := (isBasis_countableBasis (v e₀)).exists_subset_of_mem_open
      (show (⟨z a, h⟩ : v e₀) ∈ Subtype.val ⁻¹' O a from hzO a)
      ((hOo a).preimage continuous_subtypeVal)
    exact ⟨B, hB, h, h1, h2⟩
  choose B hB hzv' hzB hBO using hbas
  have hninj : ¬ Function.Injective B := fun hinj ↦ he₀ (by
    have hc := (countable_countableBasis (v e₀)).to_subtype
    have : Function.Injective fun a ↦ (⟨B a, hB a⟩ : countableBasis (v e₀)) :=
      fun a a' h ↦ hinj (congrArg Subtype.val h)
    exact countable_coe_iff.mp this.countable)
  obtain ⟨a, a', haa, hne⟩ := Function.not_injective_iff.mp hninj
  obtain ⟨W, hW, hWB⟩ := isOpen_induced_iff.mp ((isBasis_countableBasis _).isOpen (hB a))
  have hzW : z a ∈ W ∩ v e₀ := by
    have := hzB a
    rw [← hWB] at this
    exact ⟨this, hzv' a⟩
  obtain ⟨w, ⟨hwW, hwv⟩, k, hk⟩ := mem_closure_iff.mp (hzc a) _ (hW.inter (hvo e₀)) hzW
  have hwB : (⟨w, hwv⟩ : v e₀) ∈ B a := by
    rw [← hWB]
    exact hwW
  have h1 := hOx a w (hBO a hwB) _ k hk.symm
  have h2 := hOx a' w (hBO a' (haa ▸ hwB)) _ k hk.symm
  exact hne (Subtype.ext (Subtype.ext (h1.symm.trans h2)))

end

/-! ### The space is a sequentially quotient `s`-image of a locally separable metric space -/

private theorem metrizable_sum (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [MetrizableSpace X] [MetrizableSpace Y] : MetrizableSpace (X ⊕ Y) := by
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  let m : MetricSpace (X ⊕ Y) := Metric.metricSpaceSum
  exact @EMetricSpace.metrizableSpace _ (@MetricSpace.toEMetricSpace _ m)

private theorem metrizable_sigma (I : Type) (X : I → Type) [∀ i, TopologicalSpace (X i)]
    [∀ i, MetrizableSpace (X i)] : MetrizableSpace (Σ i, X i) := by
  let _ := fun i ↦ metrizableSpaceMetric (X i)
  let m : MetricSpace (Σ i, X i) := Metric.Sigma.metricSpace
  exact @EMetricSpace.metrizableSpace _ (@MetricSpace.toEMetricSpace _ m)

/-- The first piece: over a limit point there is a copy of the Cantor set. -/
private inductive M₀ : Type
  | dot (n : ℕ) (a : A) (d : D)
  | lim (b : L) (a : A)

/-- The coordinates in the first piece. -/
private def e₀ : M₀ → (ℕ → ℕ) × (ℕ → Bool) × A
  | M₀.dot n a d => (codeD d, fun i ↦ decide (i < n), a)
  | M₀.lim b a => (codeL b, fun _ ↦ true, a)

private instance : TopologicalSpace M₀ := TopologicalSpace.induced e₀ inferInstance

private theorem lt_agree {n k : ℕ} (h : ∀ i ≤ n, decide (i < k) = decide (i < n)) : k = n := by
  rcases lt_trichotomy k n with hl | hl | hl
  · have := h k hl.le
    simp [hl] at this
  · exact hl
  · have := h n le_rfl
    simp [hl] at this

private theorem e₀_injective : Function.Injective e₀ := by
  rintro (⟨n, a, d⟩ | ⟨b, a⟩) (⟨n', a', d'⟩ | ⟨b', a'⟩) h
  · have h1 : codeD d = codeD d' := congrArg Prod.fst h
    have h2 : (fun i ↦ decide (i < n)) = fun i ↦ decide (i < n') := congrArg (·.2.1) h
    have h3 : a = a' := congrArg (·.2.2) h
    rw [codeD_agree (d := d') (e := d) fun i _ ↦ congrFun h1 i,
      lt_agree (n := n') (k := n) fun i _ ↦ congrFun h2 i, h3]
  · have h1 : codeD d = codeL b' := congrArg Prod.fst h
    exact absurd (fun i _ ↦ (congrFun h1 i).symm) codeL_ne
  · have h1 : codeL b = codeD d' := congrArg Prod.fst h
    exact absurd (fun i _ ↦ congrFun h1 i) codeL_ne
  · have h1 : codeL b = codeL b' := congrArg Prod.fst h
    have h3 : a = a' := congrArg (·.2.2) h
    rw [codeL_injective h1, h3]

private theorem isEmbedding_e₀ : IsEmbedding e₀ := ⟨⟨rfl⟩, e₀_injective⟩

private instance : MetrizableSpace M₀ := isEmbedding_e₀.metrizableSpace

private instance : SeparableSpace M₀ :=
  have := isEmbedding_e₀.secondCountableTopology
  inferInstance

/-- The map on the first piece. -/
private def f₀ : M₀ → X
  | M₀.dot n a d => X.dot n a d
  | M₀.lim b _ => X.lim b

private theorem eventually_agree {Z T : Type} [TopologicalSpace Z] [TopologicalSpace T]
    [DiscreteTopology T] {q : Z → ℕ → T} (hq : Continuous q) (x : Z) (m : ℕ) :
    ∀ᶠ y in 𝓝 x, ∀ i < m, q y i = q x i := by
  refine (eventually_all_finite (finite_Iio m)).mpr fun i _ ↦ ?_
  exact ((continuous_apply i).comp hq).continuousAt.eventually_mem
    ((isOpen_discrete {q x i}).mem_nhds rfl)

private theorem continuous_f₀ : Continuous f₀ := by
  have h0 : Continuous e₀ := isEmbedding_e₀.continuous
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨hU1, hU2⟩ := isOpen_X.mp hU
  rcases x with ⟨n, a, d⟩ | ⟨b, a⟩
  · filter_upwards [eventually_agree h0.fst (M₀.dot n a d) (d.1 + 1),
      eventually_agree h0.snd.fst (M₀.dot n a d) (n + 1),
      h0.snd.snd.continuousAt.eventually_mem ((hU1 n d).mem_nhds hx)] with y h1 h2 h3
    rcases y with ⟨n', a', d'⟩ | ⟨b', a'⟩
    · obtain rfl : d' = d := codeD_agree fun i hi ↦ h1 i (Nat.lt_succ_of_le hi)
      obtain rfl : n' = n := lt_agree fun i hi ↦ h2 i (Nat.lt_succ_of_le hi)
      exact h3
    · exact absurd (fun i hi ↦ h1 i (Nat.lt_succ_of_le hi)) codeL_ne
  · obtain ⟨m, h1, h2⟩ := hU2 b hx
    filter_upwards [eventually_agree h0.fst (M₀.lim b a) m,
      eventually_agree h0.snd.fst (M₀.lim b a) m] with y h3 h4
    rcases y with ⟨n', a', d'⟩ | ⟨b', a'⟩
    · refine h2 _ _ _ (pre_iff.mpr h3) fun hn ↦ ?_
      have : decide (n' < n') = true := h4 n' hn
      simp at this
    · exact h1 b' fun i hi ↦ dig_injective (h3 i hi)

/-- The piece for the value `a` in the column `n`. -/
private inductive M₁ (p : ℕ × A) : Type
  | dot (d : D)
  | lim (b : L) (h : b p.1 = p.2)

/-- The coordinates in the pieces for one column. -/
private def e₁ (p : ℕ × A) : M₁ p → ℕ → ℕ
  | M₁.dot d => codeD d
  | M₁.lim b _ => codeL b

private instance (p : ℕ × A) : TopologicalSpace (M₁ p) :=
  TopologicalSpace.induced (e₁ p) inferInstance

private theorem e₁_injective (p : ℕ × A) : Function.Injective (e₁ p) := by
  rintro (d | ⟨b, hb⟩) (d' | ⟨b', hb'⟩) h
  · have h1 : codeD d = codeD d' := h
    rw [codeD_agree (d := d') (e := d) fun i _ ↦ congrFun h1 i]
  · have h1 : codeD d = codeL b' := h
    exact absurd (fun i _ ↦ (congrFun h1 i).symm) codeL_ne
  · have h1 : codeL b = codeD d' := h
    exact absurd (fun i _ ↦ congrFun h1 i) codeL_ne
  · have h1 : codeL b = codeL b' := h
    obtain rfl := codeL_injective h1
    rfl

private theorem isEmbedding_e₁ (p : ℕ × A) : IsEmbedding (e₁ p) := ⟨⟨rfl⟩, e₁_injective p⟩

private instance (p : ℕ × A) : MetrizableSpace (M₁ p) := (isEmbedding_e₁ p).metrizableSpace

private instance (p : ℕ × A) : SeparableSpace (M₁ p) :=
  have := (isEmbedding_e₁ p).secondCountableTopology
  inferInstance

/-- The map on the pieces for one column. -/
private def f₁ (p : ℕ × A) : M₁ p → X
  | M₁.dot d => X.dot p.1 p.2 d
  | M₁.lim b _ => X.lim b

private theorem continuous_f₁ (p : ℕ × A) : Continuous (f₁ p) := by
  have h0 : Continuous (e₁ p) := (isEmbedding_e₁ p).continuous
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨-, hU2⟩ := isOpen_X.mp hU
  rcases x with d | ⟨b, hb⟩
  · filter_upwards [eventually_agree h0 (M₁.dot d) (d.1 + 1)] with y h1
    rcases y with d' | ⟨b', hb'⟩
    · obtain rfl : d' = d := codeD_agree fun i hi ↦ h1 i (Nat.lt_succ_of_le hi)
      exact hx
    · exact absurd (fun i hi ↦ h1 i (Nat.lt_succ_of_le hi)) codeL_ne
  · obtain ⟨m, h1, h2⟩ := hU2 b hx
    filter_upwards [eventually_agree h0 (M₁.lim b hb) m] with y h3
    rcases y with d' | ⟨b', hb'⟩
    · exact h2 _ _ _ (pre_iff.mpr h3) fun _ ↦ hb.symm
    · exact h1 b' fun i hi ↦ dig_injective (h3 i hi)

/-- The locally separable domain. -/
private abbrev M : Type := M₀ ⊕ Σ p : ℕ × A, M₁ p

private instance : MetrizableSpace M :=
  have := metrizable_sigma (ℕ × A) M₁
  metrizable_sum _ _

/-- The map onto the space. -/
private def f : M → X := Sum.elim f₀ fun x ↦ f₁ x.1 x.2

private theorem continuous_f : Continuous f :=
  continuous_f₀.sumElim (continuous_sigma continuous_f₁)

private theorem isLocallySeparable_M : IsLocallySeparable M := by
  have key (Z : Type) [TopologicalSpace Z] [SeparableSpace Z] (j : Z → M)
      (hj : IsOpenEmbedding j) (z : Z) : ∃ U : Set M, IsOpen U ∧ j z ∈ U ∧ SeparableSpace U :=
    ⟨range j, hj.isOpen_range, mem_range_self z,
      rangeFactorization_surjective.denseRange.separableSpace
        hj.continuous.rangeFactorization⟩
  rintro (x | ⟨p, x⟩)
  · exact key M₀ Sum.inl IsOpenEmbedding.inl x
  · exact key (M₁ p) (fun x ↦ Sum.inr ⟨p, x⟩) (IsOpenEmbedding.inr.comp .sigmaMk) x

private theorem separable_fibre (x : X) : SeparableSpace (f ⁻¹' {x} : Set M) := by
  suffices h : IsSeparable (f ⁻¹' {x} : Set M) from h.separableSpace
  rcases x with ⟨n, a, d⟩ | b
  · refine Countable.isSeparable (((countable_singleton
      (Sum.inr ⟨(n, a), M₁.dot d⟩ : M)).insert (Sum.inl (M₀.dot n a d))).mono ?_)
    rintro ((⟨n', a', d'⟩ | ⟨b', a'⟩) | ⟨⟨n', a'⟩, (d' | ⟨b', hb'⟩)⟩) hx
    · cases (show X.dot n' a' d' = X.dot n a d from hx)
      exact Or.inl rfl
    · cases (show X.lim b' = X.dot n a d from hx)
    · cases (show X.dot n' a' d' = X.dot n a d from hx)
      exact Or.inr rfl
    · cases (show X.lim b' = X.dot n a d from hx)
  · have h1 : Continuous fun a : A ↦ (Sum.inl (M₀.lim b a) : M) := by
      refine continuous_inl.comp (isEmbedding_e₀.continuous_iff.mpr ?_)
      exact continuous_const.prodMk (continuous_const.prodMk continuous_id)
    refine ((isSeparable_range h1).union (countable_range fun n : ℕ ↦
      (Sum.inr ⟨(n, b n), M₁.lim b rfl⟩ : M)).isSeparable).mono ?_
    rintro ((⟨n', a', d'⟩ | ⟨b', a'⟩) | ⟨⟨n', a'⟩, (d' | ⟨b', hb'⟩)⟩) hx
    · cases (show X.dot n' a' d' = X.lim b from hx)
    · cases (show X.lim b' = X.lim b from hx)
      exact Or.inl ⟨a', rfl⟩
    · cases (show X.dot n' a' d' = X.lim b from hx)
    · cases (show X.lim b' = X.lim b from hx)
      obtain rfl : b n' = a' := hb'
      exact Or.inr ⟨n', rfl⟩

private theorem surjective_f : Function.Surjective f := by
  rintro (⟨n, a, d⟩ | b)
  · exact ⟨Sum.inl (M₀.dot n a d), rfl⟩
  · exact ⟨Sum.inl (M₀.lim b (b 0)), rfl⟩

/-- A subsequence of a convergent sequence lifts. -/
private def Lifts (y : ℕ → X) (y₀ : X) : Prop :=
  ∃ (φ : ℕ → ℕ) (x : ℕ → M) (x₀ : M),
    StrictMono φ ∧ Tendsto x atTop (𝓝 x₀) ∧ f x₀ = y₀ ∧ ∀ n, f (x n) = y (φ n)

private theorem Lifts.of_comp {y : ℕ → X} {y₀ : X} {ψ : ℕ → ℕ} (hψ : StrictMono ψ)
    (h : Lifts (y ∘ ψ) y₀) : Lifts y y₀ := by
  obtain ⟨φ, x, x₀, hφ, hx, h1, h2⟩ := h
  exact ⟨ψ ∘ φ, x, x₀, hψ.comp hφ, hx, h1, h2⟩

private theorem lifts_dot {y : ℕ → X} {n : ℕ} {a : A} {d : D}
    (hy : Tendsto y atTop (𝓝 (X.dot n a d))) : Lifts y (X.dot n a d) := by
  have h1 := hy.eventually ((isOpen_slab n d isOpen_univ).mem_nhds ⟨a, trivial, rfl⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp h1
  have h2 (k : ℕ) : ∃ c, X.dot n c d = y (k + N) := by
    obtain ⟨c, -, hc⟩ := hN (k + N) (Nat.le_add_left _ _)
    exact ⟨c, hc⟩
  choose c hc using h2
  have hca : Tendsto c atTop (𝓝 a) := by
    refine tendsto_nhds.mpr fun O hO ha ↦ ?_
    have h3 := (hy.comp (tendsto_add_atTop_nat N)).eventually
      ((isOpen_slab n d hO).mem_nhds ⟨a, ha, rfl⟩)
    refine h3.mono fun k hk ↦ ?_
    have hk' : y (k + N) ∈ slab n d O := hk
    rw [← hc k] at hk'
    exact (dot_mem_slab.mp hk').2.2
  refine ⟨fun k ↦ k + N, fun k ↦ Sum.inl (M₀.dot n (c k) d), Sum.inl (M₀.dot n a d),
    fun _ _ h ↦ Nat.add_lt_add_right h N, ?_, rfl, hc⟩
  refine (continuous_inl.tendsto _).comp (isEmbedding_e₀.tendsto_nhds_iff.mpr ?_)
  exact tendsto_const_nhds.prodMk_nhds (tendsto_const_nhds.prodMk_nhds hca)

private theorem tendsto_code {b : L} {q : ℕ → ℕ → ℕ}
    (h : ∀ m, ∀ᶠ k in atTop, ∀ i < m, q k i = codeL b i) : Tendsto q atTop (𝓝 (codeL b)) :=
  tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr'
    ((h (i + 1)).mono fun _ hk ↦ (hk i (Nat.lt_succ_self i)).symm)

private theorem lifts_lim {y : ℕ → X} {b : L} (hy : Tendsto y atTop (𝓝 (X.lim b))) :
    Lifts y (X.lim b) := by
  have hH (z : ℕ → X) (hz : Tendsto z atTop (𝓝 (X.lim b))) (m : ℕ) :
      ∀ᶠ k in atTop, z k ∈ H b m :=
    hz.eventually ((isClopen_H b m).isOpen.mem_nhds (lim_mem_H.mpr fun _ _ ↦ rfl))
  by_cases hL : ∃ᶠ k in atTop, ∃ c, X.lim c = y k
  · obtain ⟨ψ, hψ, hc⟩ := extraction_of_frequently_atTop hL
    choose c hc using hc
    refine ⟨ψ, fun k ↦ Sum.inl (M₀.lim (c k) (b 0)), Sum.inl (M₀.lim b (b 0)), hψ, ?_, rfl, hc⟩
    refine (continuous_inl.tendsto _).comp (isEmbedding_e₀.tendsto_nhds_iff.mpr ?_)
    refine Tendsto.prodMk_nhds (tendsto_code fun m ↦ ?_) tendsto_const_nhds
    refine (hH _ (hy.comp hψ.tendsto_atTop) m).mono fun k hk i hi ↦ ?_
    have hk' : y (ψ k) ∈ H b m := hk
    rw [← hc k] at hk'
    exact congrArg dig (lim_mem_H.mp hk' i hi)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hL)
  have h1 (k : ℕ) : ∃ n a d, X.dot n a d = y (k + N) := by
    rcases h : y (k + N) with ⟨n, a, d⟩ | c
    · exact ⟨n, a, d, rfl⟩
    · exact absurd ⟨c, h.symm⟩ (hN (k + N) (Nat.le_add_left _ _))
  have hadd : StrictMono fun k ↦ k + N := fun _ _ h ↦ Nat.add_lt_add_right h N
  refine Lifts.of_comp hadd ?_
  have hy' := hy.comp hadd.tendsto_atTop
  choose n a d hnad using h1
  have hd (m : ℕ) : ∀ᶠ k in atTop, ∀ i < m, codeD (d k) i = codeL b i := by
    refine (hH _ hy' m).mono fun k hk ↦ pre_iff.mp ?_
    have hk' : y (k + N) ∈ H b m := hk
    rw [← hnad k] at hk'
    exact dot_mem_H.mp hk'
  by_cases hn : Tendsto n atTop atTop
  · obtain ⟨a₀, -, φ, hφ, hlim⟩ := isCompact_univ.tendsto_subseq fun k ↦ mem_univ (a k)
    refine ⟨φ, fun k ↦ Sum.inl (M₀.dot (n (φ k)) (a (φ k)) (d (φ k))), Sum.inl (M₀.lim b a₀), hφ,
      ?_, rfl, fun k ↦ hnad (φ k)⟩
    refine (continuous_inl.tendsto _).comp (isEmbedding_e₀.tendsto_nhds_iff.mpr ?_)
    refine Tendsto.prodMk_nhds (tendsto_code fun m ↦ hφ.tendsto_atTop.eventually (hd m))
      (Tendsto.prodMk_nhds ?_ hlim)
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    refine ((hn.comp hφ.tendsto_atTop).eventually (eventually_gt_atTop i)).mono fun k hk ↦ ?_
    exact (decide_eq_true hk).symm
  · obtain ⟨r, hr⟩ := not_forall.mp fun h ↦ hn (tendsto_atTop.mpr h)
    have hfr : ∃ᶠ k in atTop, ∃ j : Iio r, n k = j :=
      (not_eventually.mp hr).mono fun k hk ↦ ⟨⟨n k, not_le.mp hk⟩, rfl⟩
    obtain ⟨j, hj⟩ := frequently_exists.mp hfr
    have hU : ∀ᶠ k in atTop, n k = j → a k = b j := by
      by_contra hno
      obtain ⟨ψ, hψ, hbad⟩ := extraction_of_frequently_atTop (not_eventually.mp hno)
      have h2 : Tendsto (fun k ↦ X.dot j (a (ψ k)) (d (ψ k))) atTop (𝓝 (X.lim b)) := by
        refine (hy'.comp hψ.tendsto_atTop).congr fun k ↦ ?_
        have h3 : n (ψ k) = j := (Classical.not_imp.mp (hbad k)).1
        rw [← h3]
        exact (hnad (ψ k)).symm
      obtain ⟨k, hk⟩ := exists_eq_of_tendsto h2
      exact hbad k fun _ ↦ hk
    obtain ⟨ψ, hψ, hgood⟩ := extraction_of_frequently_atTop (hj.and_eventually hU)
    refine ⟨ψ, fun k ↦ Sum.inr ⟨(j, b j), M₁.dot (d (ψ k))⟩, Sum.inr ⟨(j, b j), M₁.lim b rfl⟩,
      hψ, ?_, rfl, fun k ↦ ?_⟩
    · refine (continuous_inr.tendsto _).comp ((continuous_sigmaMk.tendsto _).comp
        ((isEmbedding_e₁ _).tendsto_nhds_iff.mpr ?_))
      exact tendsto_code fun m ↦ hψ.tendsto_atTop.eventually (hd m)
    · refine Eq.trans ?_ (hnad (ψ k))
      rw [(hgood k).2 (hgood k).1, (hgood k).1]
      rfl

/-- **TBE-OP-4379**, answered in the negative: a Hausdorff space can be the image of a locally
separable metric space under a sequentially quotient map with separable fibres without being such
an image under a pseudo-sequence-covering map with separable fibres. -/
public theorem op4379 : ¬ LinZhangSeqQuotientSImageLocSepMetricIsPseudoSeqCovering := by
  intro h
  have hlift : ∀ (y : ℕ → X) (y₀ : X), Tendsto y atTop (𝓝 y₀) → Lifts y y₀ := by
    rintro y (⟨n, a, d⟩ | b) hy
    · exact lifts_dot hy
    · exact lifts_lim hy
  obtain ⟨N, _, g, hN, hg, hs⟩ := h X ⟨M, metrizableSpaceMetric M, f, isLocallySeparable_M,
    ⟨continuous_f, surjective_f, hlift⟩, separable_fibre⟩
  exact no_model hN hg hs

end TopologyByExample.OpenProblems.Resolved.ColumnSequences
