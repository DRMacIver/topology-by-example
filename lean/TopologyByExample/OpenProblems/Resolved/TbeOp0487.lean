/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension

/-!
# A product with the irrationals which raises the dimension of the Čech–Stone compactification

There is a Tychonoff space `X` with `dim βX = 0` and `dim β(X × ℕ^ℕ) > 0` (TBE-OP-0487).

The points of `X` are vectors of bits. Some bits declare rational tests `f([s]) ⊆ (a, b)` which
together determine a continuous `f : ℕ^ℕ → [0, 1]`, so that `(x, p) ↦ f_x p` is continuous. The
other bits are indexed by a well-founded tree: each one approximates, with error less than `3/4`,
a function of `f_x` and countably many earlier bits. Every continuous function on `X` is such a
function, which gives `βX` a clopen base. A clopen separation of the fibres of `(x, p) ↦ f_x p`
would depend on only countably many bits. Shrinking cylinders in `ℕ^ℕ`, with some slack in the
allowed errors, then give a continuous two-valued function on the nondecreasing rational sequences
which separates limit `0` from limit `1`, and a supremum argument shows there is none.

The idea of separating labels from the tests for continuity was inspired by Claude and Cinna
Davis, *Metrizable spaces whose completions all have larger small inductive dimension*.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ContinuaAndDimension

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0487

/-! ### Codes for continuous functions on the Baire space -/

/-- Continuous functions from the Baire space to the unit interval. -/
abbrev Fn := C(ℕ → ℕ, unitInterval)

/-- A finite string `s` and rational bounds `a`, `b`, standing for `f([s]) ⊆ (a, b)`. -/
abbrev Test := List ℕ × ℚ × ℚ

/-- A set of tests, as a point of a countable product. -/
abbrev Code := Test → Bool

/-- The cylinder of sequences starting with `s`. -/
def cyl (s : List ℕ) : Set (ℕ → ℕ) := {p | ∀ (i : ℕ) (h : i < s.length), p i = s[i]}

/-- A bit as a real number. -/
def bval (b : Bool) : ℝ := if b then 1 else 0

/-- The function `f` passes the test `u`. -/
def Valid (u : Test) (f : Fn) : Prop :=
  ∀ p ∈ cyl u.1, (u.2.1 : ℝ) < f p ∧ (f p : ℝ) < u.2.2

/-- The tests in `m` are passed by `f` and are fine enough to determine it. -/
def Codes (m : Code) (f : Fn) : Prop :=
  (∀ u, m u = true → Valid u f) ∧
    ∀ p : ℕ → ℕ, ∀ ε > (0 : ℝ), ∃ u, m u = true ∧ p ∈ cyl u.1 ∧ (u.2.2 : ℝ) - u.2.1 < ε

/-- The codes which code some function. -/
def M : Set Code := {m | ∃ f, Codes m f}

open Classical in
/-- The function coded by `m`. -/
noncomputable def decode (m : Code) : Fn :=
  if h : ∃ f, Codes m f then h.choose else ContinuousMap.const _ 0

theorem codes_unique {m m' : Code} {f f' : Fn} (h : Codes m f) (h' : Codes m' f')
    (hle : ∀ u, m u = true → m' u = true) : f = f' := by
  ext p
  refine eq_of_forall_dist_le fun ε hε ↦ ?_
  obtain ⟨u, hu, hp, hw⟩ := h.2 p ε hε
  have h1 := h.1 u hu p hp
  have h2 := h'.1 u (hle u hu) p hp
  rw [Real.dist_eq, abs_le]
  constructor <;> linarith

theorem decode_eq {m : Code} {f : Fn} (h : Codes m f) : decode m = f := by
  have he : ∃ f, Codes m f := ⟨f, h⟩
  rw [decode, dite_eq_left_of_eq_true (eq_true he)]
  exact codes_unique he.choose_spec h fun _ hu ↦ hu

theorem codes_decode {m : Code} (h : m ∈ M) : Codes m (decode m) := by
  obtain ⟨f, hf⟩ := h
  rwa [decode_eq hf]

theorem decode_mono {m m' : Code} (h : m ∈ M) (h' : m' ∈ M) (hle : ∀ u, m u = true → m' u = true) :
    decode m = decode m' :=
  codes_unique (codes_decode h) (codes_decode h') hle

/-- The first `n` entries of a sequence. -/
def pref (p : ℕ → ℕ) (n : ℕ) : List ℕ := (List.range n).map p

theorem mem_cyl_pref {p q : ℕ → ℕ} {n : ℕ} : q ∈ cyl (pref p n) ↔ ∀ i < n, q i = p i := by
  simp [cyl, pref]

theorem exists_cyl_subset {p : ℕ → ℕ} {U : Set (ℕ → ℕ)} (hU : U ∈ 𝓝 p) :
    ∃ n, cyl (pref p n) ⊆ U := by
  obtain ⟨t, ⟨x, n, rfl⟩, hp, ht⟩ :=
    (PiNat.isTopologicalBasis_cylinders fun _ : ℕ ↦ ℕ).mem_nhds_iff.1 hU
  refine ⟨n, fun q hq ↦ ht fun i hi ↦ ?_⟩
  rw [mem_cyl_pref] at hq
  rw [hq i hi]
  exact hp i hi

theorem isClopen_cyl (s : List ℕ) : IsClopen (cyl s) := by
  have : cyl s = ⋂ i : Fin s.length, (fun p : ℕ → ℕ ↦ p i) ⁻¹' {s[i.val]} := by
    ext p
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    exact ⟨fun h i ↦ h i i.isLt, fun h i hi ↦ h ⟨i, hi⟩⟩
  rw [this]
  exact isClopen_iInter_of_finite fun i ↦ (isClopen_discrete _).preimage (continuous_apply _)

theorem exists_test {f : Fn} (p : ℕ → ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ u, Valid u f ∧ p ∈ cyl u.1 ∧ (u.2.2 : ℝ) - u.2.1 < ε := by
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (show (f p : ℝ) - ε / 3 < f p by linarith)
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (show (f p : ℝ) < f p + ε / 3 by linarith)
  have hU : (fun q ↦ (f q : ℝ)) ⁻¹' Ioo (a : ℝ) b ∈ 𝓝 p :=
    (continuous_subtypeVal.comp f.continuous).continuousAt.preimage_mem_nhds
      (Ioo_mem_nhds ha' hb)
  obtain ⟨n, hn⟩ := exists_cyl_subset hU
  refine ⟨(pref p n, a, b), fun q hq ↦ hn hq, mem_cyl_pref.2 fun _ _ ↦ rfl, ?_⟩
  change (b : ℝ) - a < ε
  linarith

theorem exists_code (f : Fn) : ∃ m, Codes m f := by
  classical
  refine ⟨fun u ↦ decide (Valid u f), fun u hu ↦ of_decide_eq_true hu, fun p ε hε ↦ ?_⟩
  obtain ⟨u, hu, hp, hw⟩ := exists_test (f := f) p hε
  exact ⟨u, decide_eq_true hu, hp, hw⟩

theorem exists_codes_tendsto {fk : ℕ → Fn} {f : Fn}
    (h : ∀ p, Tendsto (fun z : ℕ × (ℕ → ℕ) ↦ fk z.1 z.2) (atTop ×ˢ 𝓝 p) (𝓝 (f p))) :
    ∃ (m : Code) (mk : ℕ → Code), Codes m f ∧ (∀ k, Codes (mk k) (fk k)) ∧
      Tendsto mk atTop (𝓝 m) := by
  classical
  let m : Code := fun u ↦ decide (Valid u f ∧ ∀ᶠ k in atTop, Valid u (fk k))
  let mk : ℕ → Code := fun k u ↦ decide ((m u = true ∧ Valid u (fk k)) ∨
    (Valid u (fk k) ∧ (u.2.2 : ℝ) - u.2.1 < 1 / (k + 1)))
  refine ⟨m, mk, ⟨fun u hu ↦ (of_decide_eq_true hu).1, fun p ε hε ↦ ?_⟩,
    fun k ↦ ⟨fun u hu ↦ ?_, fun p ε hε ↦ ?_⟩, ?_⟩
  · obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (show (f p : ℝ) - ε / 3 < f p by linarith)
    obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (show (f p : ℝ) < f p + ε / 3 by linarith)
    have hf : (fun q ↦ (f q : ℝ)) ⁻¹' Ioo (a : ℝ) b ∈ 𝓝 p :=
      (continuous_subtypeVal.comp f.continuous).continuousAt.preimage_mem_nhds
        (Ioo_mem_nhds ha' hb)
    have hk : ∀ᶠ z : ℕ × (ℕ → ℕ) in atTop ×ˢ 𝓝 p, (fk z.1 z.2 : ℝ) ∈ Ioo (a : ℝ) b :=
      (continuous_subtypeVal.tendsto _).comp (h p) (Ioo_mem_nhds ha' hb)
    obtain ⟨pa, hpa, pb, hpb, hab⟩ := eventually_prod_iff.1 hk
    obtain ⟨n, hn⟩ := exists_cyl_subset (inter_mem hf hpb)
    refine ⟨(pref p n, a, b), decide_eq_true ⟨fun q hq ↦ (hn hq).1, ?_⟩,
      mem_cyl_pref.2 fun _ _ ↦ rfl, ?_⟩
    · exact hpa.mono fun k hk q hq ↦ hab hk (hn hq).2
    · change (b : ℝ) - a < ε
      linarith
  · rcases of_decide_eq_true hu with h' | h'
    exacts [h'.2, h'.1]
  · obtain ⟨u, hu, hp, hw⟩ := exists_test (f := fk k) p
      (lt_min hε (show (0 : ℝ) < 1 / (k + 1) by positivity))
    exact ⟨u, decide_eq_true (Or.inr ⟨hu, hw.trans_le (min_le_right _ _)⟩), hp,
      hw.trans_le (min_le_left _ _)⟩
  · refine tendsto_pi_nhds.2 fun u ↦ ?_
    rw [nhds_discrete, tendsto_pure]
    by_cases hu : m u = true
    · filter_upwards [(of_decide_eq_true hu).2] with k hk
      rw [hu]
      exact decide_eq_true (Or.inl ⟨hu, hk⟩)
    · rw [Bool.not_eq_true] at hu
      by_cases hw : (0 : ℝ) < (u.2.2 : ℝ) - u.2.1
      · filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hw] with k hk
        rw [hu]
        refine decide_eq_false ?_
        rintro (h' | h')
        · rw [hu] at h'
          exact Bool.false_ne_true h'.1
        · exact absurd (h'.2.trans hk) (lt_irrefl _)
      · refine Eventually.of_forall fun k ↦ ?_
        rw [hu]
        refine decide_eq_false ?_
        rintro (h' | h')
        · rw [hu] at h'
          exact Bool.false_ne_true h'.1
        · have hp : (fun i ↦ u.1.getD i 0) ∈ cyl u.1 := fun i hi ↦ by simp [hi]
          have := h'.1 _ hp
          exact hw (by linarith)

/-! ### The bits -/

/-- Names of bits: copies of tests, and choices depending on countably many earlier bits. -/
inductive Bit : Type
  /-- The copy `ξ` of the test `u`. -/
  | test (u : Test) (ξ : ℝ)
  /-- An approximation to a function of the coded map and the bits `D`. -/
  | choice (D : ℕ → Bit) (G : Fn → (ℕ → Bool) → unitInterval)

/-- The bit `i` and all bits below it obey their rules, relative to the code `m`. -/
def Full : Bit → Code → (Bit → Bool) → Prop
  | .test u ξ, m, b => b (.test u ξ) = true → m u = true
  | .choice D G, m, b => (∀ n, Full (D n) m b) ∧
      (ContinuousOn (fun y : Code × (Bit → Bool) ↦ G (decode y.1) (fun n ↦ y.2 (D n)))
          {y | y.1 ∈ M ∧ ∀ n, Full (D n) y.1 y.2} →
        |bval (b (.choice D G)) - G (decode m) (fun n ↦ b (D n))| < 3 / 4)

/-- The choice function `G` is continuous where the bits below it are admissible. -/
def Good (D : ℕ → Bit) (G : Fn → (ℕ → Bool) → unitInterval) : Prop :=
  ContinuousOn (fun y : Code × (Bit → Bool) ↦ G (decode y.1) (fun n ↦ y.2 (D n)))
    {y | y.1 ∈ M ∧ ∀ n, Full (D n) y.1 y.2}

theorem full_test {u ξ m b} : Full (.test u ξ) m b ↔ (b (.test u ξ) = true → m u = true) := by
  rw [Full]

theorem full_choice {D G m b} : Full (.choice D G) m b ↔ (∀ n, Full (D n) m b) ∧
    (Good D G → |bval (b (.choice D G)) - G (decode m) (fun n ↦ b (D n))| < 3 / 4) := by
  rw [Full]
  rfl

/-- A bit together with all bits it depends on. -/
def desc : Bit → Set Bit
  | .test u ξ => {.test u ξ}
  | .choice D G => insert (.choice D G) (⋃ n, desc (D n))

theorem mem_desc (i : Bit) : i ∈ desc i := by
  cases i with
  | test u ξ => rw [desc]; rfl
  | choice D G => rw [desc]; exact mem_insert _ _

theorem desc_sub_choice (D G) (n : ℕ) : desc (D n) ⊆ desc (.choice D G) := by
  intro j hj
  rw [desc.eq_def (.choice D G)]
  exact mem_insert_of_mem _ (mem_iUnion.2 ⟨n, hj⟩)

theorem desc_countable (i : Bit) : (desc i).Countable := by
  induction i with
  | test u ξ => rw [desc]; exact countable_singleton _
  | choice D G ih => rw [desc]; exact (countable_iUnion ih).insert _

theorem desc_trans (i : Bit) : ∀ j ∈ desc i, desc j ⊆ desc i := by
  induction i with
  | test u ξ =>
    intro j hj
    rw [desc.eq_def (.test u ξ)] at hj
    rw [mem_singleton_iff.1 hj]
  | choice D G ih =>
    intro j hj
    rw [desc.eq_def (.choice D G)] at hj
    rcases hj with rfl | hj
    · exact Subset.rfl
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hj
      exact (ih n j hn).trans (desc_sub_choice D G n)

/-- A set of bits closed under dependencies. -/
def Closed (S : Set Bit) : Prop := ∀ i ∈ S, desc i ⊆ S

/-- The closure of a set of bits under dependencies. -/
def cl (E : Set Bit) : Set Bit := ⋃ i ∈ E, desc i

theorem subset_cl (E : Set Bit) : E ⊆ cl E := fun i hi ↦ mem_biUnion hi (mem_desc i)

theorem closed_cl (E : Set Bit) : Closed (cl E) := by
  intro j hj
  obtain ⟨i, hi, hj⟩ := mem_iUnion₂.1 hj
  exact (desc_trans i j hj).trans (subset_biUnion_of_mem (u := desc) hi)

theorem countable_cl {E : Set Bit} (h : E.Countable) : (cl E).Countable :=
  h.biUnion fun i _ ↦ desc_countable i

theorem Closed.dep {S : Set Bit} (hS : Closed S) {D G} (h : Bit.choice D G ∈ S) (n : ℕ) :
    D n ∈ S :=
  hS _ h (desc_sub_choice D G n (mem_desc _))

theorem full_congr (i : Bit) : ∀ (m : Code) (b b' : Bit → Bool), (∀ j ∈ desc i, b j = b' j) →
    (Full i m b ↔ Full i m b') := by
  induction i with
  | test u ξ =>
    intro m b b' h
    rw [full_test, full_test, h _ (mem_desc _)]
  | choice D G ih =>
    intro m b b' h
    have h1 : (fun n ↦ b (D n)) = fun n ↦ b' (D n) :=
      funext fun n ↦ h _ (desc_sub_choice D G n (mem_desc _))
    rw [full_choice, full_choice, h1, h _ (mem_desc _)]
    exact and_congr_left' <|
      forall_congr' fun n ↦ ih n m b b' fun j hj ↦ h j (desc_sub_choice D G n hj)

theorem full_mono {m m' : Code} (hm : m ∈ M) (hm' : m' ∈ M) (hle : ∀ u, m u = true → m' u = true)
    {b : Bit → Bool} (i : Bit) (h : Full i m b) : Full i m' b := by
  induction i with
  | test u ξ =>
    rw [full_test] at h ⊢
    exact fun hb ↦ hle u (h hb)
  | choice D G ih =>
    rw [full_choice] at h ⊢
    rw [← decode_mono hm hm' hle]
    exact ⟨fun n ↦ ih n (h.1 n), h.2⟩

/-! ### The space -/

open Classical in
/-- The tests declared by a vector of bits. -/
noncomputable def dec (x : Bit → Bool) : Code := fun u ↦ decide (∃ ξ, x (.test u ξ) = true)

theorem dec_eq_true {x : Bit → Bool} {u : Test} :
    dec x u = true ↔ ∃ ξ, x (.test u ξ) = true := by
  classical
  exact decide_eq_true_iff

/-- The points of the space. -/
def Xset : Set (Bit → Bool) := {x | dec x ∈ M ∧ ∀ i, Full i (dec x) x}

/-- The function on the Baire space determined by a point. -/
noncomputable def fX (x : Xset) : Fn := decode (dec x.val)

theorem continuous_evalX : Continuous fun z : Xset × (ℕ → ℕ) ↦ fX z.1 z.2 := by
  refine continuous_iff_continuousAt.2 fun z ↦ ?_
  refine Metric.tendsto_nhds.2 fun ε hε ↦ ?_
  obtain ⟨u, hu, hp, hw⟩ := (codes_decode z.1.property.1).2 z.2 ε hε
  obtain ⟨ξ, hξ⟩ := dec_eq_true.1 hu
  have h1 : ∀ᶠ y : Xset × (ℕ → ℕ) in 𝓝 z, y.1.val (.test u ξ) = true := by
    have hc : Continuous fun y : Xset × (ℕ → ℕ) ↦ y.1.val (.test u ξ) :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst)
    exact ((isOpen_discrete {true}).preimage hc).mem_nhds hξ
  have h2 : ∀ᶠ y : Xset × (ℕ → ℕ) in 𝓝 z, y.2 ∈ cyl u.1 :=
    ((isClopen_cyl u.1).isOpen.preimage continuous_snd).mem_nhds hp
  filter_upwards [h1, h2] with y hy1 hy2
  have a := (codes_decode y.1.property.1).1 u (dec_eq_true.2 ⟨ξ, hy1⟩) y.2 hy2
  have b := (codes_decode z.1.property.1).1 u hu z.2 hp
  rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
  unfold fX
  constructor <;> linarith [a.1, a.2, b.1, b.2]

theorem exists_finset_of_mem_nhds {x : Xset} {V : Set Xset} (hV : V ∈ 𝓝 x) :
    ∃ E : Finset Bit, ∀ y : Xset, (∀ i ∈ E, y.val i = x.val i) → y ∈ V := by
  rw [nhds_subtype, mem_comap] at hV
  obtain ⟨W, hW, hWV⟩ := hV
  rw [nhds_pi, Filter.mem_pi] at hW
  obtain ⟨I, hI, t, ht, hIW⟩ := hW
  refine ⟨hI.toFinset, fun y hy ↦ hWV (hIW fun i hi ↦ ?_)⟩
  rw [hy i (hI.mem_toFinset.2 hi)]
  exact mem_of_mem_nhds (ht i)

/-! ### Lifting partial assignments -/

open Classical in
/-- Extend the bits `b'` on `S`, keeping those of `b₀` where the error allows. -/
noncomputable def lift (S : Set Bit) (c : Bit → ℝ) (m : Code) (b' b₀ : Bit → Bool) : Bit → Bool
  | .test u ξ => if .test u ξ ∈ S then b' (.test u ξ) else b₀ (.test u ξ) && m u
  | .choice D G =>
    if .choice D G ∈ S then b' (.choice D G)
    else if Good D G →
        |bval (b₀ (.choice D G)) - G (decode m) (fun n ↦ lift S c m b' b₀ (D n))|
          ≤ c (.choice D G)
      then b₀ (.choice D G)
      else decide ((1 : ℝ) / 2 ≤ G (decode m) (fun n ↦ lift S c m b' b₀ (D n)))

theorem lift_of_mem {S c m b' b₀} {i : Bit} (h : i ∈ S) : lift S c m b' b₀ i = b' i := by
  cases i with
  | test u ξ => rw [lift]; exact ite_eq_left_of_eq_true _ _ (eq_true h)
  | choice D G => rw [lift]; exact ite_eq_left_of_eq_true _ _ (eq_true h)

theorem nearest (t : unitInterval) : |bval (decide ((1 : ℝ) / 2 ≤ t)) - t| ≤ 1 / 2 := by
  have h0 := t.property.1
  have h1 := t.property.2
  unfold bval
  rw [abs_le]
  split
  · rename_i h
    have := of_decide_eq_true h
    constructor <;> linarith
  · rename_i h
    have := lt_of_not_ge (mt decide_eq_true h)
    constructor <;> linarith

/-- All thresholds lie in `[1/2, 3/4)`. -/
def Range (c : Bit → ℝ) : Prop := ∀ j, 1 / 2 ≤ c j ∧ c j < 3 / 4

theorem lift_choice_le {S c m b' b₀ D G} (hc : Range c) (h : Bit.choice D G ∉ S)
    (hG : Good D G) :
    |bval (lift S c m b' b₀ (.choice D G)) -
      G (decode m) (fun n ↦ lift S c m b' b₀ (D n))| ≤ c (.choice D G) := by
  classical
  rw [lift.eq_def S c m b' b₀ (.choice D G)]
  dsimp only
  split
  · contradiction
  split
  · rename_i hh
    exact hh hG
  · exact (nearest _).trans (hc _).1

theorem lift_full {S c m b' b₀} (hS : Closed S) (hc : Range c) (h : ∀ i ∈ S, Full i m b')
    (i : Bit) : Full i m (lift S c m b' b₀) := by
  induction i with
  | test u ξ =>
    by_cases hi : Bit.test u ξ ∈ S
    · exact (full_congr _ _ _ _ fun j hj ↦ lift_of_mem (hS _ hi hj)).2 (h _ hi)
    · rw [full_test, lift, ite_eq_right_of_eq_false _ _ (eq_false hi)]
      simp
  | choice D G ih =>
    by_cases hi : Bit.choice D G ∈ S
    · exact (full_congr _ _ _ _ fun j hj ↦ lift_of_mem (hS _ hi hj)).2 (h _ hi)
    · exact full_choice.2 ⟨ih, fun hG ↦ (lift_choice_le hc hi hG).trans_lt (hc _).2⟩

theorem tendsto_G {α : Type*} {l : Filter α} {D G} (hG : Good D G) {m : Code} {b : Bit → Bool}
    (hm : m ∈ M) (hb : ∀ n, Full (D n) m b) {m' : α → Code} {β : α → Bit → Bool}
    (hm' : Tendsto m' l (𝓝 m)) (h : ∀ᶠ a in l, m' a ∈ M ∧ ∀ n, Full (D n) (m' a) (β a))
    (hβ : ∀ n, ∀ j ∈ desc (D n), ∀ᶠ a in l, β a j = b j) :
    Tendsto (fun a ↦ (G (decode (m' a)) (fun n ↦ β a (D n)) : ℝ)) l
      (𝓝 (G (decode m) (fun n ↦ b (D n)))) := by
  classical
  let γ : α → Bit → Bool := fun a j ↦ if j ∈ ⋃ n, desc (D n) then β a j else b j
  have hγ : ∀ a n, ∀ j ∈ desc (D n), γ a j = β a j := fun a n j hj ↦
    ite_eq_left_of_eq_true _ _ (eq_true (mem_iUnion.2 ⟨n, hj⟩))
  have h1 : ∀ a, (fun n ↦ γ a (D n)) = fun n ↦ β a (D n) := fun a ↦
    funext fun n ↦ hγ a n _ (mem_desc _)
  have h2 : Tendsto (fun a ↦ (m' a, γ a)) l
      (𝓝[{y | y.1 ∈ M ∧ ∀ n, Full (D n) y.1 y.2}] (m, b)) := by
    refine tendsto_nhdsWithin_iff.2 ⟨hm'.prodMk_nhds (tendsto_pi_nhds.2 fun j ↦ ?_),
      h.mono fun a ha ↦ ⟨ha.1, fun n ↦ (full_congr _ _ _ _ (hγ a n)).2 (ha.2 n)⟩⟩
    rw [nhds_discrete, tendsto_pure]
    by_cases hj : j ∈ ⋃ n, desc (D n)
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hj
      filter_upwards [hβ n j hn] with a ha
      rw [hγ a n j hn, ha]
    · exact Eventually.of_forall fun a ↦ ite_eq_right_of_eq_false _ _ (eq_false hj)
  have h3 := (hG (m, b) ⟨hm, hb⟩).tendsto.comp h2
  have h4 := (continuous_subtypeVal.tendsto _).comp h3
  refine h4.congr fun a ↦ ?_
  change (G (decode (m' a)) (fun n ↦ γ a (D n)) : ℝ) = _
  rw [h1]

theorem lift_tendsto {α : Type*} {l : Filter α} {S T : Set Bit} {c : Bit → ℝ} {m : Code}
    {m' : α → Code} {b' : α → Bit → Bool} {b₀ : Bit → Bool} (hS : Closed S) (hc : Range c)
    (hT : Closed T) (hm' : Tendsto m' l (𝓝 m))
    (h : ∀ᶠ a in l, m' a ∈ M ∧ ∀ i ∈ S, Full i (m' a) (b' a))
    (hb' : ∀ i ∈ S, i ∈ T → ∀ᶠ a in l, b' a i = b₀ i) (hm : m ∈ M)
    (hb₀ : ∀ i ∈ T, Full i m b₀)
    (hs : ∀ D G, Bit.choice D G ∈ T → Bit.choice D G ∉ S → Good D G →
      |bval (b₀ (.choice D G)) - G (decode m) (fun n ↦ b₀ (D n))| < c (.choice D G)) :
    ∀ i ∈ T, ∀ᶠ a in l, lift S c (m' a) (b' a) b₀ i = b₀ i := by
  suffices ∀ i, i ∈ T → ∀ j ∈ desc i, ∀ᶠ a in l, lift S c (m' a) (b' a) b₀ j = b₀ j from
    fun i hi ↦ this i hi i (mem_desc i)
  have hmem : ∀ i ∈ S, i ∈ T → ∀ᶠ a in l, lift S c (m' a) (b' a) b₀ i = b₀ i := by
    intro i hiS hiT
    filter_upwards [hb' i hiS hiT] with a ha
    rw [lift_of_mem hiS, ha]
  intro i
  induction i with
  | test u ξ =>
    intro hi j hj
    rw [desc.eq_def (.test u ξ)] at hj
    obtain rfl := mem_singleton_iff.1 hj
    by_cases hiS : Bit.test u ξ ∈ S
    · exact hmem _ hiS hi
    have h1 := tendsto_pi_nhds.1 hm' u
    rw [nhds_discrete, tendsto_pure] at h1
    filter_upwards [h1] with a ha
    rw [lift, ite_eq_right_of_eq_false _ _ (eq_false hiS), ha]
    cases hb : b₀ (.test u ξ)
    · rfl
    · simp [full_test.1 (hb₀ _ hi) hb]
  | choice D G ih =>
    intro hi j hj
    have hD : ∀ n, ∀ k ∈ desc (D n), ∀ᶠ a in l, lift S c (m' a) (b' a) b₀ k = b₀ k :=
      fun n ↦ ih n (hT.dep hi n)
    rw [desc.eq_def (.choice D G)] at hj
    rcases hj with rfl | hj
    swap
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hj
      exact hD n j hn
    by_cases hiS : Bit.choice D G ∈ S
    · exact hmem _ hiS hi
    by_cases hG : Good D G
    · have h1 : Tendsto (fun a ↦
            (G (decode (m' a)) (fun n ↦ lift S c (m' a) (b' a) b₀ (D n)) : ℝ)) l
          (𝓝 (G (decode m) (fun n ↦ b₀ (D n)))) :=
        tendsto_G hG hm (fun n ↦ hb₀ _ (hT.dep hi n)) hm'
          (h.mono fun a ha ↦ ⟨ha.1, fun n ↦ lift_full hS hc ha.2 _⟩) hD
      have h2 := ((tendsto_const_nhds (x := bval (b₀ (.choice D G)))).sub h1).abs
      filter_upwards [h2.eventually_lt_const (hs D G hi hiS hG)] with a ha
      rw [lift, ite_eq_right_of_eq_false _ _ (eq_false hiS)]
      exact ite_eq_left_of_eq_true _ _ (eq_true fun _ ↦ ha.le)
    · refine Eventually.of_forall fun a ↦ ?_
      rw [lift, ite_eq_right_of_eq_false _ _ (eq_false hiS)]
      exact ite_eq_left_of_eq_true _ _ (eq_true fun h ↦ absurd h hG)

/-! ### Realising partial assignments by points -/

/-- The test bits with a given copy index. -/
def freshSet (ξ : ℝ) : Set Bit := range fun u ↦ Bit.test u ξ

open Classical in
/-- Declare the code `m` using the copy `ξ₀` of the tests. -/
noncomputable def freshen (ξ₀ : ℝ) (m : Code) (b : Bit → Bool) : Bit → Bool
  | .test u ξ => if ξ = ξ₀ then m u else b (.test u ξ)
  | .choice D G => b (.choice D G)

theorem freshen_of_notMem {ξ₀ m b} {i : Bit} (h : ∀ u, i ≠ .test u ξ₀) :
    freshen ξ₀ m b i = b i := by
  cases i with
  | test u ξ => exact ite_eq_right_of_eq_false _ _ (eq_false fun e ↦ h u (by rw [e]))
  | choice D G => rfl

theorem exists_fresh {S : Set Bit} (hS : S.Countable) : ∃ ξ : ℝ, ∀ u, Bit.test u ξ ∉ S := by
  have h : (⋃ u : Test, (Bit.test u) ⁻¹' S).Countable :=
    countable_iUnion fun u ↦ hS.preimage fun _ _ h ↦ (Bit.test.inj h).2
  have : (⋃ u : Test, (Bit.test u) ⁻¹' S) ≠ univ := fun e ↦
    Cardinal.not_countable_real (e ▸ h)
  obtain ⟨ξ, hξ⟩ := (ne_univ_iff_exists_notMem _).1 this
  exact ⟨ξ, fun u hu ↦ hξ (mem_iUnion.2 ⟨u, hu⟩)⟩

theorem real_spec {S : Set Bit} {c : Bit → ℝ} {m : Code} {b b₀ : Bit → Bool} {ξ : ℝ}
    (hS : Closed S) (hc : Range c) (hfr : ∀ u, Bit.test u ξ ∉ S) (hm : m ∈ M)
    (h : ∀ i ∈ S, Full i m b) :
    let z := lift (S ∪ freshSet ξ) c m (freshen ξ m b) b₀
    z ∈ Xset ∧ dec z = m ∧ ∀ i ∈ S, z i = b i := by
  intro z
  have hfresh : ∀ i ∈ S, ∀ u, i ≠ .test u ξ := fun i hi u e ↦ hfr u (e ▸ hi)
  have hS' : Closed (S ∪ freshSet ξ) := by
    rintro i (hi | ⟨u, rfl⟩)
    · exact (hS i hi).trans subset_union_left
    · change desc (.test u ξ) ⊆ _
      rw [desc]
      exact singleton_subset_iff.2 (Or.inr ⟨u, rfl⟩)
  have hfz : ∀ u, freshen ξ m b (.test u ξ) = m u :=
    fun u ↦ ite_eq_left_of_eq_true _ _ (eq_true rfl)
  have hfull : ∀ i, Full i m z := by
    refine lift_full hS' hc ?_
    rintro i (hi | ⟨u, rfl⟩)
    · exact (full_congr _ _ _ _ fun j hj ↦ freshen_of_notMem (hfresh j (hS i hi hj))).2 (h i hi)
    · change Full (.test u ξ) m _
      rw [full_test, hfz]
      exact id
  have hdec : dec z = m := by
    funext u
    rw [Bool.eq_iff_iff, dec_eq_true]
    refine ⟨fun ⟨η, hη⟩ ↦ full_test.1 (hfull _) hη, fun hu ↦ ⟨ξ, ?_⟩⟩
    change lift (S ∪ freshSet ξ) c m (freshen ξ m b) b₀ (.test u ξ) = true
    rw [lift_of_mem (Or.inr ⟨u, rfl⟩), hfz, hu]
  refine ⟨⟨hdec ▸ hm, hdec ▸ hfull⟩, hdec, fun i hi ↦ ?_⟩
  change lift (S ∪ freshSet ξ) c m (freshen ξ m b) b₀ i = b i
  rw [lift_of_mem (Or.inl hi), freshen_of_notMem (hfresh i hi)]

theorem realise {S : Set Bit} {m : Code} {b : Bit → Bool} (hS : Closed S) (hSc : S.Countable)
    (hm : m ∈ M) (h : ∀ i ∈ S, Full i m b) :
    ∃ x : Xset, dec x.val = m ∧ ∀ i ∈ S, x.val i = b i := by
  obtain ⟨ξ, hξ⟩ := exists_fresh hSc
  have := real_spec (b₀ := b) (c := fun _ ↦ 1 / 2) hS (fun _ ↦ by norm_num) hξ hm h
  exact ⟨⟨_, this.1⟩, this.2.1, this.2.2⟩

theorem realise_tendsto {α : Type*} {l : Filter α} {S T : Set Bit} (hS : Closed S)
    (hSc : S.Countable) (hT : Closed T) (hTc : T.Countable) (x : Xset) {m : Code} (hm : m ∈ M)
    (hxm : ∀ u, dec x.val u = true → m u = true) {m' : α → Code} {b' : α → Bit → Bool}
    (hm' : Tendsto m' l (𝓝 m)) (h : ∀ᶠ a in l, m' a ∈ M ∧ ∀ i ∈ S, Full i (m' a) (b' a))
    (hb : ∀ i ∈ S, ∀ᶠ a in l, b' a i = x.val i) :
    ∃ y : α → Xset, (∀ᶠ a in l, dec (y a).val = m' a ∧ ∀ i ∈ S, (y a).val i = b' a i) ∧
      ∀ j ∈ T, ∀ᶠ a in l, (y a).val j = x.val j := by
  classical
  obtain ⟨ξ, hξ⟩ := exists_fresh (hSc.union hTc)
  have hξS : ∀ u, Bit.test u ξ ∉ S := fun u hu ↦ hξ u (Or.inl hu)
  have hξT : ∀ u, Bit.test u ξ ∉ T := fun u hu ↦ hξ u (Or.inr hu)
  have hfull : ∀ i, Full i m x.val := fun i ↦ full_mono x.property.1 hm hxm i (x.property.2 i)
  let err : Bit → ℝ
    | .test _ _ => 0
    | .choice D G => |bval (x.val (.choice D G)) - G (decode m) (fun n ↦ x.val (D n))|
  let c : Bit → ℝ := fun j ↦ if err j < 3 / 4 then (max (1 / 2) (err j) + 3 / 4) / 2 else 1 / 2
  have hc : Range c := by
    intro j
    change 1 / 2 ≤ ite _ _ _ ∧ ite _ _ _ < _
    split
    · rename_i hj
      have h1 : max (1 / 2) (err j) < 3 / 4 := max_lt (by norm_num) hj
      have h2 := le_max_left (1 / 2) (err j)
      constructor <;> linarith
    · norm_num
  let z : α → Bit → Bool := fun a ↦ lift (S ∪ freshSet ξ) c (m' a) (freshen ξ (m' a) (b' a)) x.val
  let y : α → Xset := fun a ↦ if hz : z a ∈ Xset then ⟨z a, hz⟩ else x
  have hz : ∀ᶠ a in l, z a ∈ Xset ∧ dec (z a) = m' a ∧ ∀ i ∈ S, z a i = b' a i :=
    h.mono fun a ha ↦ real_spec hS hc hξS ha.1 ha.2
  have hyz : ∀ᶠ a in l, (y a).val = z a := by
    filter_upwards [hz] with a ha
    exact congrArg Subtype.val (dite_eq_left_of_eq_true (eq_true ha.1))
  refine ⟨y, ?_, fun j hj ↦ ?_⟩
  · filter_upwards [hz, hyz] with a ha ha'
    rw [ha']
    exact ha.2
  have hS' : Closed (S ∪ freshSet ξ) := by
    rintro i (hi | ⟨u, rfl⟩)
    · exact (hS i hi).trans subset_union_left
    · change desc (.test u ξ) ⊆ _
      rw [desc]
      exact singleton_subset_iff.2 (Or.inr ⟨u, rfl⟩)
  have hfresh : ∀ i ∈ S, ∀ u, i ≠ .test u ξ := fun i hi u e ↦ hξS u (e ▸ hi)
  have h1 : ∀ᶠ a in l, z a j = x.val j := by
    refine lift_tendsto (T := T) hS' hc hT hm' ?_ ?_ hm (fun i _ ↦ hfull i) ?_ j hj
    · filter_upwards [h] with a ha
      refine ⟨ha.1, ?_⟩
      rintro i (hi | ⟨u, rfl⟩)
      · exact (full_congr _ _ _ _ fun k hk ↦
          freshen_of_notMem (hfresh k (hS i hi hk))).2 (ha.2 i hi)
      · change Full (.test u ξ) _ _
        rw [full_test]
        intro hu
        exact (ite_eq_left_of_eq_true _ _ (eq_true rfl)).symm.trans hu
    · rintro i (hi | ⟨u, rfl⟩) hiT
      · filter_upwards [hb i hi] with a ha
        rw [freshen_of_notMem (hfresh i hi), ha]
      · exact absurd hiT (hξT u)
    · intro D G _ _ hG
      have he : err (.choice D G) < 3 / 4 := (full_choice.1 (hfull _)).2 hG
      change err (.choice D G) < ite _ _ _
      rw [ite_eq_left_of_eq_true _ _ (eq_true he)]
      have h1 : max (1 / 2) (err (.choice D G)) < 3 / 4 := max_lt (by norm_num) he
      have h2 := le_max_right (1 / 2) (err (.choice D G))
      linarith
  filter_upwards [h1, hyz] with a ha ha'
  rw [ha', ha]

/-! ### Continuous functions on the space depend on countably many bits -/

/-- A basic condition: finitely many values of a code and of the bits. -/
abbrev Cond := List (Test × Bool) × List (Bit × Bool)

/-- The pair `(m, x)` satisfies the condition `c`. -/
def InCyl (c : Cond) (m : Code) (x : Xset) : Prop :=
  m ∈ M ∧ (∀ u, dec x.val u = true → m u = true) ∧ (∀ p ∈ c.1, m p.1 = p.2) ∧
    ∀ p ∈ c.2, x.val p.1 = p.2

theorem countable_conds {S : Set Bit} (hS : S.Countable) :
    {c : Cond | ∀ p ∈ c.2, p.1 ∈ S}.Countable := by
  have := hS.to_subtype
  have h : {l : List (Bit × Bool) | ∀ p ∈ l, p.1 ∈ S}.Countable := by
    refine (countable_range (List.map (Prod.map (Subtype.val : S → Bit) (id : Bool → Bool)))).mono
      fun l hl ↦ ?_
    refine ⟨l.pmap (fun p hp ↦ (⟨p.1, hp⟩, p.2)) hl, ?_⟩
    simp [List.map_pmap]
  refine ((countable_univ (α := List (Test × Bool))).prod h).mono fun c hc ↦ ?_
  exact ⟨mem_univ _, hc⟩

theorem capture (g : Xset → ℝ) (hg : Continuous g) :
    ∃ S : Set Bit, Closed S ∧ S.Countable ∧ S.Nonempty ∧ ∀ x x' : Xset, fX x = fX x' →
      (∀ i ∈ S, x.val i = x'.val i) → g x = g x' := by
  classical
  let Wit : Cond → ℚ × ℚ → Cond → Prop := fun c J c' ↦ (∃ m x, InCyl c' m x) ∧
    ∀ m x, InCyl c' m x → InCyl c m x ∧ g x ∈ Ioo (J.1 : ℝ) J.2
  let wit : Cond → ℚ × ℚ → Cond := fun c J ↦ if h : ∃ c', Wit c J c' then h.choose else ([], [])
  let step : Set Bit → Set Bit := fun S ↦
    cl (S ∪ ⋃ c ∈ {c : Cond | ∀ p ∈ c.2, p.1 ∈ S}, ⋃ J, {j | j ∈ (wit c J).2.map Prod.fst})
  let Sn : ℕ → Set Bit := fun n ↦ step^[n] (desc (.test ([], 0, 0) 0))
  have hsucc : ∀ n, Sn (n + 1) = step (Sn n) := fun n ↦ iterate_succ_apply' _ _ _
  have hmono : Monotone Sn := monotone_nat_of_le_succ fun n ↦ by
    rw [hsucc]
    exact subset_union_left.trans (subset_cl _)
  have hcl : ∀ n, Closed (Sn n) := by
    intro n
    cases n with
    | zero => exact fun i hi ↦ desc_trans _ i hi
    | succ n =>
      rw [hsucc]
      exact closed_cl _
  have hcount : ∀ n, (Sn n).Countable := by
    intro n
    induction n with
    | zero => exact desc_countable _
    | succ n ih =>
      rw [hsucc]
      refine countable_cl (ih.union ((countable_conds ih).biUnion fun c _ ↦
        countable_iUnion fun J ↦ ?_))
      exact ((wit c J).2.map Prod.fst).finite_toSet.countable
  let S : Set Bit := ⋃ n, Sn n
  have hS : Closed S := by
    intro i hi
    obtain ⟨n, hn⟩ := mem_iUnion.1 hi
    exact (hcl n i hn).trans (subset_iUnion Sn n)
  have hSc : S.Countable := countable_iUnion hcount
  refine ⟨S, hS, hSc, ⟨_, mem_iUnion.2 ⟨0, mem_desc _⟩⟩, ?_⟩
  suffices key : ∀ x x' : Xset, fX x = fX x' → (∀ i ∈ S, x.val i = x'.val i) → ¬ g x < g x' by
    intro x x' hf hx
    exact le_antisymm (not_lt.1 (key x' x hf.symm fun i hi ↦ (hx i hi).symm))
      (not_lt.1 (key x x' hf hx))
  intro x x' hf hxx hlt
  let mm : Code := fun u ↦ dec x.val u || dec x'.val u
  have hmm : mm ∈ M := by
    have h1 := codes_decode x.property.1
    have h2 := codes_decode x'.property.1
    rw [show decode (dec x'.val) = decode (dec x.val) from hf.symm] at h2
    refine ⟨decode (dec x.val), fun u hu ↦ ?_, fun p ε hε ↦ ?_⟩
    · rcases Bool.or_eq_true_iff.1 hu with hu | hu
      exacts [h1.1 u hu, h2.1 u hu]
    · obtain ⟨u, hu, hp, hw⟩ := h1.2 p ε hε
      exact ⟨u, Bool.or_eq_true_iff.2 (Or.inl hu), hp, hw⟩
  have hxm : ∀ u, dec x.val u = true → mm u = true := fun u h ↦ Bool.or_eq_true_iff.2 (Or.inl h)
  have hx'm : ∀ u, dec x'.val u = true → mm u = true := fun u h ↦ Bool.or_eq_true_iff.2 (Or.inr h)
  obtain ⟨t, ht, ht'⟩ := exists_rat_btwn hlt
  obtain ⟨q, -, hq⟩ := exists_rat_btwn (show g x - 1 < g x by linarith)
  have hopen : ∃ (Ft : Finset Test) (E : Finset S), ∀ m'' ∈ M, (∀ u ∈ Ft, m'' u = mm u) →
      ∀ b'' : Bit → Bool, (∀ i ∈ S, Full i m'' b'') → (∀ i ∈ E, b'' i = x'.val i) →
        ∃ y : Xset, dec y.val = m'' ∧ (∀ i ∈ S, y.val i = b'' i) ∧ (t : ℝ) < g y := by
    by_contra hcon
    have hbad : ∀ a : Finset Test × Finset S, ∃ m'' : Code, ∃ b'' : Bit → Bool,
        m'' ∈ M ∧ (∀ u ∈ a.1, m'' u = mm u) ∧ (∀ i ∈ S, Full i m'' b'') ∧
        (∀ i ∈ a.2, b'' i = x'.val i) ∧
        ∀ y : Xset, dec y.val = m'' → (∀ i ∈ S, y.val i = b'' i) → g y ≤ t := by
      intro a
      by_contra h
      refine hcon ⟨a.1, a.2, fun m'' h1 h2 b'' h3 h4 ↦ ?_⟩
      by_contra h5
      exact h ⟨m'', b'', h1, h2, h3, h4, fun y hy hy' ↦ not_lt.1 fun h6 ↦ h5 ⟨y, hy, hy', h6⟩⟩
    choose mk bk hk1 hk2 hk3 hk4 hk5 using hbad
    have hV : {y : Xset | (t : ℝ) < g y} ∈ 𝓝 x' :=
      (isOpen_lt continuous_const hg).mem_nhds ht'
    obtain ⟨E, hE⟩ := exists_finset_of_mem_nhds hV
    have hmk : Tendsto mk atTop (𝓝 mm) := by
      refine tendsto_pi_nhds.2 fun u ↦ ?_
      rw [nhds_discrete, tendsto_pure]
      filter_upwards [eventually_ge_atTop (({u} : Finset Test), (∅ : Finset S))] with a ha
      exact hk2 a u (ha.1 (Finset.mem_singleton_self u))
    obtain ⟨y, hy, hyx⟩ := realise_tendsto (l := atTop) (T := cl E) hS hSc (closed_cl _)
      (countable_cl E.finite_toSet.countable) x' hmm hx'm hmk
      (Eventually.of_forall fun a ↦ ⟨hk1 a, hk3 a⟩) (b' := bk) (fun i hi ↦ by
        filter_upwards [eventually_ge_atTop ((∅ : Finset Test), ({⟨i, hi⟩} : Finset S))] with a ha
        exact hk4 a ⟨i, hi⟩ (ha.2 (Finset.mem_singleton_self _)))
    have h1 : ∀ᶠ a in atTop, ∀ j ∈ E, (y a).val j = x'.val j :=
      (eventually_all_finset E).2 fun j hj ↦ hyx j (subset_cl _ hj)
    obtain ⟨a, ha1, ha2⟩ := (h1.and hy).exists
    exact absurd (hE _ ha1) (not_lt.2 (hk5 a _ ha2.1 ha2.2))
  obtain ⟨Ft, E, hop⟩ := hopen
  have hV : g ⁻¹' Ioo (q : ℝ) t ∈ 𝓝 x := (isOpen_Ioo.preimage hg).mem_nhds ⟨hq, ht⟩
  obtain ⟨E₂, hE₂⟩ := exists_finset_of_mem_nhds hV
  let c : Cond := (Ft.toList.map fun u ↦ (u, mm u), E.toList.map fun i ↦ (i.val, x'.val i.val))
  let c' : Cond := (c.1, c.2 ++ E₂.toList.map fun i ↦ (i, x.val i))
  have hxc : InCyl c' mm x := by
    refine ⟨hmm, hxm, fun p hp ↦ ?_, fun p hp ↦ ?_⟩
    · obtain ⟨u, -, rfl⟩ := List.mem_map.1 hp
      rfl
    · rcases List.mem_append.1 hp with hp | hp
      · obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp
        exact hxx _ i.property
      · obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp
        rfl
  have hwit : ∃ d, Wit c (q, t) d :=
    ⟨c', ⟨mm, x, hxc⟩, fun m1 x1 h1 ↦ ⟨⟨h1.1, h1.2.1, h1.2.2.1, fun p hp ↦
      h1.2.2.2 p (List.mem_append_left _ hp)⟩, hE₂ x1 fun i hi ↦
        h1.2.2.2 (i, x.val i) (List.mem_append_right _
          (List.mem_map.2 ⟨i, Finset.mem_toList.2 hi, rfl⟩))⟩⟩
  have hw : Wit c (q, t) (wit c (q, t)) := by
    have : wit c (q, t) = hwit.choose := dite_eq_left_of_eq_true (eq_true hwit)
    rw [this]
    exact hwit.choose_spec
  have hcS : ∀ p ∈ c.2, p.1 ∈ S := by
    intro p hp
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp
    exact i.property
  have hwS : ∀ p ∈ (wit c (q, t)).2, p.1 ∈ S := by
    have hfin : ∀ l : List (Bit × Bool), (∀ p ∈ l, p.1 ∈ S) → ∃ n, ∀ p ∈ l, p.1 ∈ Sn n := by
      intro l
      induction l with
      | nil => exact fun _ ↦ ⟨0, by simp⟩
      | cons a l ih =>
        intro h
        obtain ⟨n, hn⟩ := ih fun p hp ↦ h p (List.mem_cons_of_mem _ hp)
        obtain ⟨k, hk⟩ := mem_iUnion.1 (h a List.mem_cons_self)
        refine ⟨max n k, fun p hp ↦ ?_⟩
        rcases List.mem_cons.1 hp with rfl | hp
        exacts [hmono (le_max_right n k) hk, hmono (le_max_left n k) (hn p hp)]
    obtain ⟨n, hn⟩ := hfin c.2 hcS
    intro p hp
    refine mem_iUnion.2 ⟨n + 1, ?_⟩
    rw [hsucc]
    refine subset_cl _ (Or.inr (mem_biUnion (x := c) hn (mem_iUnion.2 ⟨(q, t), ?_⟩)))
    exact List.mem_map.2 ⟨p, hp, rfl⟩
  obtain ⟨⟨m1, x1, h1⟩, hw⟩ := hw
  have h2 := (hw m1 x1 h1).1
  have hfull1 : ∀ i ∈ S, Full i m1 x1.val := fun i _ ↦
    full_mono x1.property.1 h1.1 h1.2.1 i (x1.property.2 i)
  obtain ⟨y, hy1, hy2, hy3⟩ := hop m1 h1.1
    (fun u hu ↦ h2.2.2.1 (u, mm u) (List.mem_map.2 ⟨u, Finset.mem_toList.2 hu, rfl⟩)) x1.val hfull1
    fun i hi ↦ h2.2.2.2 (i.val, x'.val i.val) (List.mem_map.2 ⟨i, Finset.mem_toList.2 hi, rfl⟩)
  have hyc : InCyl (wit c (q, t)) m1 y :=
    ⟨h1.1, fun u hu ↦ hy1 ▸ hu, h1.2.2.1, fun p hp ↦
      (hy2 _ (hwS p hp)).trans (h1.2.2.2 p hp)⟩
  exact lt_irrefl _ (hy3.trans (hw m1 y hyc).2.2)

/-! ### The Čech–Stone compactification of the space has dimension zero -/

theorem exists_bit (g : Xset → unitInterval) (hg : Continuous g) :
    ∃ i : Bit, ∀ x : Xset, |bval (x.val i) - g x| < 3 / 4 := by
  classical
  obtain ⟨S, hS, hSc, hSne, hcap⟩ := capture (fun x ↦ (g x : ℝ))
    (continuous_subtypeVal.comp hg)
  obtain ⟨D, hD⟩ := hSc.exists_eq_range hSne
  have hDS : ∀ n, D n ∈ S := fun n ↦ hD ▸ mem_range_self n
  let G : Fn → (ℕ → Bool) → unitInterval := fun f v ↦
    if h : ∃ x : Xset, fX x = f ∧ (fun n ↦ x.val (D n)) = v then g h.choose else 0
  have hG : ∀ x : Xset, G (fX x) (fun n ↦ x.val (D n)) = g x := by
    intro x
    have h : ∃ x' : Xset, fX x' = fX x ∧ (fun n ↦ x'.val (D n)) = fun n ↦ x.val (D n) :=
      ⟨x, rfl, rfl⟩
    refine (dite_eq_left_of_eq_true (eq_true h)).trans (Subtype.ext ?_)
    refine hcap _ _ h.choose_spec.1 fun i hi ↦ ?_
    rw [hD] at hi
    obtain ⟨n, rfl⟩ := hi
    exact congrFun h.choose_spec.2 n
  have hfull : ∀ {y : Code × (Bit → Bool)}, (∀ n, Full (D n) y.1 y.2) →
      ∀ i ∈ S, Full i y.1 y.2 := by
    intro y hy i hi
    rw [hD] at hi
    obtain ⟨n, rfl⟩ := hi
    exact hy n
  have hgood : Good D G := by
    rintro ⟨m, b⟩ ⟨hm, hb⟩
    obtain ⟨x, hx, hxb⟩ := realise hS hSc hm (hfull hb)
    have hval : ∀ (m'' : Code) (b'' : Bit → Bool) (y : Xset), dec y.val = m'' →
        (∀ i ∈ S, y.val i = b'' i) → G (decode m'') (fun n ↦ b'' (D n)) = g y := by
      intro m'' b'' y h1 h2
      have h3 : (fun n ↦ b'' (D n)) = fun n ↦ y.val (D n) := funext fun n ↦ (h2 _ (hDS n)).symm
      rw [h3, ← h1]
      exact hG y
    change Tendsto _ (𝓝[_] (m, b)) (𝓝 (G (decode m) (fun n ↦ b (D n))))
    rw [hval m b x hx hxb]
    refine fun V hV ↦ ?_
    have hgV : g ⁻¹' V ∈ 𝓝 x := hg.continuousAt.preimage_mem_nhds hV
    obtain ⟨E, hE⟩ := exists_finset_of_mem_nhds hgV
    have hco : ∀ i : Bit, Tendsto (fun y : Code × (Bit → Bool) ↦ y.2 i)
        (𝓝[{y | y.1 ∈ M ∧ ∀ n, Full (D n) y.1 y.2}] (m, b)) (pure (b i)) := by
      intro i
      rw [← nhds_discrete]
      exact (((continuous_apply i).comp continuous_snd).tendsto (m, b)).mono_left
        nhdsWithin_le_nhds
    obtain ⟨y, hy, hyx⟩ := realise_tendsto
      (l := 𝓝[{y : Code × (Bit → Bool) | y.1 ∈ M ∧ ∀ n, Full (D n) y.1 y.2}] (m, b))
      (T := cl E) hS hSc (closed_cl _) (countable_cl E.finite_toSet.countable) x hm
      (fun u h ↦ hx ▸ h) (m' := Prod.fst) (b' := Prod.snd)
      ((continuous_fst.tendsto (m, b)).mono_left nhdsWithin_le_nhds)
      (eventually_mem_nhdsWithin.mono fun y hy ↦ ⟨hy.1, hfull hy.2⟩)
      (fun i hi ↦ by
        rw [hxb i hi]
        exact tendsto_pure.1 (hco i))
    have h1 : ∀ᶠ a in 𝓝[{y : Code × (Bit → Bool) | y.1 ∈ M ∧ ∀ n, Full (D n) y.1 y.2}] (m, b),
        ∀ j ∈ E, (y a).val j = x.val j :=
      (eventually_all_finset E).2 fun j hj ↦ hyx j (subset_cl _ hj)
    rw [mem_map]
    filter_upwards [h1, hy] with a ha1 ha2
    change G (decode a.1) (fun n ↦ a.2 (D n)) ∈ V
    rw [hval a.1 a.2 (y a) ha2.1 ha2.2]
    exact hE _ ha1
  refine ⟨.choice D G, fun x ↦ ?_⟩
  have := (full_choice.1 (x.property.2 (.choice D G))).2 hgood
  rwa [show decode (dec x.val) = fX x from rfl, hG] at this

theorem exists_clopen_nhds {z : StoneCech Xset} {U : Set (StoneCech Xset)} (hU : IsOpen U)
    (hz : z ∈ U) : ∃ C, IsClopen C ∧ z ∈ C ∧ C ⊆ U := by
  obtain ⟨φ, h0, h1, h01⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := z)) hU.isClosed_compl
    (disjoint_singleton_left.2 (not_not_intro hz))
  let g : Xset → unitInterval := fun x ↦ ⟨φ (stoneCechUnit x), h01 _⟩
  have hg : Continuous g := (φ.continuous.comp continuous_stoneCechUnit).subtype_mk _
  obtain ⟨i, hi⟩ := exists_bit g hg
  have hb : Continuous fun x : Xset ↦ x.val i := (continuous_apply i).comp continuous_subtypeVal
  let k := stoneCechExtend hb
  have hk : Continuous k := continuous_stoneCechExtend hb
  have hclose : ∀ w, |bval (k w) - φ w| ≤ 3 / 4 := by
    have hc : IsClosed {w | |bval (k w) - φ w| ≤ 3 / 4} :=
      isClosed_le (((continuous_of_discreteTopology (f := bval)).comp hk).sub
        φ.continuous).abs continuous_const
    refine fun w ↦ denseRange_stoneCechUnit.induction_on w hc fun x ↦ ?_
    rw [show k (stoneCechUnit x) = x.val i from stoneCechExtend_stoneCechUnit hb x]
    exact (hi x).le
  refine ⟨k ⁻¹' {false}, (isClopen_discrete _).preimage hk, ?_, fun w hw ↦ ?_⟩
  · have h := hclose z
    rw [show φ z = 0 from h0 rfl] at h
    change k z = false
    cases hkz : k z
    · rfl
    · rw [hkz] at h
      norm_num [bval] at h
  · by_contra hwU
    have h := hclose w
    rw [show φ w = 1 from h1 hwU, show k w = false from hw] at h
    norm_num [bval] at h

theorem coveringDimLe_zero : CoveringDimLe 0 (StoneCech Xset) := by
  classical
  intro k U hU hcov
  have h : ∀ z : StoneCech Xset, ∃ (i : Fin k) (C : Set (StoneCech Xset)),
      IsClopen C ∧ z ∈ C ∧ C ⊆ U i := by
    intro z
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ z)
    exact ⟨i, exists_clopen_nhds (hU i) hi⟩
  choose i C hC hzC hCU using h
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover C (fun z ↦ (hC z).isOpen)
    fun z _ ↦ mem_iUnion.2 ⟨z, hzC z⟩
  let e := t.equivFin.symm
  let V : Fin t.card → Set (StoneCech Xset) := fun j ↦
    C (e j) \ ⋃ l ∈ {l | l < j}, C (e l)
  have hVc : ∀ j, IsClopen (V j) := fun j ↦
    (hC _).diff ((toFinite {l : Fin t.card | l < j}).isClopen_biUnion fun l _ ↦ hC _)
  have hdisj : ∀ (z : StoneCech Xset) (j l : Fin t.card), z ∈ V j → z ∈ V l → ¬ l < j :=
    fun z j l hj hl hlj ↦ hj.2 (mem_biUnion hlj hl.1)
  refine ⟨t.card, V, fun j ↦ ⟨(hVc j).isOpen, i (e j), sdiff_subset.trans (hCU _)⟩,
    eq_univ_of_forall fun z ↦ ?_, fun z ↦ ?_⟩
  · have hne : (Finset.univ.filter fun j ↦ z ∈ C (e j)).Nonempty := by
      obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.1 (ht (mem_univ z))
      refine ⟨e.symm ⟨w, hw⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩⟩
      rwa [e.apply_symm_apply]
    refine mem_iUnion.2 ⟨Finset.min' _ hne, (Finset.mem_filter.1 (Finset.min'_mem _ hne)).2,
      fun hmem ↦ ?_⟩
    obtain ⟨l, hl, hzl⟩ := mem_iUnion₂.1 hmem
    exact absurd (Finset.min'_le _ l (Finset.mem_filter.2 ⟨Finset.mem_univ _, hzl⟩))
      (not_le.2 hl)
  · have : {j | z ∈ V j}.Subsingleton := fun j hj l hl ↦
      le_antisymm (not_lt.1 (hdisj z j l hj hl)) (not_lt.1 (hdisj z l j hl hj))
    exact (ncard_le_one_iff_subsingleton (s := {j | z ∈ V j})).2 this

/-! ### Good assignments -/

/-- The bit `i` has error at most `r`, or is a test bit which is switched off. -/
def Q (r : ℝ) (f : Fn) (b : Bit → Bool) : Bit → Prop
  | .test u ξ => b (.test u ξ) = false
  | .choice D G => Good D G → |bval (b (.choice D G)) - G f (fun n ↦ b (D n))| ≤ r

/-- Every bit of `S` satisfies `Q`. -/
def RGood (S : Set Bit) (r : ℝ) (f : Fn) (b : Bit → Bool) : Prop := ∀ i ∈ S, Q r f b i

theorem RGood.full {S r f b m} (h : RGood S r f b) (hS : Closed S) (hr : r < 3 / 4)
    (hm : decode m = f) : ∀ i ∈ S, Full i m b := by
  intro i
  induction i with
  | test u ξ =>
    intro hi
    rw [full_test, show b (.test u ξ) = false from h _ hi]
    exact fun e ↦ absurd e Bool.false_ne_true
  | choice D G ih =>
    intro hi
    refine full_choice.2 ⟨fun n ↦ ih n (hS.dep hi n), fun hG ↦ ?_⟩
    rw [hm]
    exact ((show Q r f b (.choice D G) from h _ hi) hG).trans_lt hr

/-- The set of all test bits. -/
def tests : Set Bit := {i | ∃ u ξ, i = .test u ξ}

theorem closed_tests : Closed tests := by
  rintro i ⟨u, ξ, rfl⟩
  rw [desc]
  exact singleton_subset_iff.2 ⟨u, ξ, rfl⟩

theorem choice_notMem_tests (D G) : Bit.choice D G ∉ tests := by
  rintro ⟨u, ξ, h⟩
  cases h

theorem rgood_tests_lift {S : Set Bit} {r : ℝ} (hr : 1 / 2 ≤ r) (hr' : r < 3 / 4) (m : Code)
    (b₀ : Bit → Bool) :
    RGood S r (decode m) (lift tests (fun _ ↦ r) m (fun _ ↦ false) b₀) := by
  intro i _
  cases i with
  | test u ξ => exact lift_of_mem ⟨u, ξ, rfl⟩
  | choice D G => exact fun hG ↦ lift_choice_le (fun _ ↦ ⟨hr, hr'⟩) (choice_notMem_tests D G) hG

theorem exists_rgood (S : Set Bit) (f : Fn) : ∃ b, RGood S (1 / 2) f b := by
  obtain ⟨m, hm⟩ := exists_code f
  rw [← decode_eq hm]
  exact ⟨_, rgood_tests_lift le_rfl (by norm_num) m fun _ ↦ false⟩

theorem rgood_limit {α : Type*} {l : Filter α} [l.NeBot] {S : Set Bit} {r : ℝ} (hS : Closed S)
    (hr : r < 3 / 4) {m : Code} {m' : α → Code} {f : Fn} {fk : α → Fn} {b : Bit → Bool}
    {bk : α → Bit → Bool} (hm : Codes m f) (hmk : ∀ a, Codes (m' a) (fk a))
    (ht : Tendsto m' l (𝓝 m)) (hg : ∀ᶠ a in l, RGood S r (fk a) (bk a))
    (hb : ∀ i ∈ S, ∀ᶠ a in l, bk a i = b i) : RGood S r f b := by
  suffices ∀ i, i ∈ S → ∀ j ∈ desc i, Q r f b j from fun i hi ↦ this i hi i (mem_desc i)
  intro i
  induction i with
  | test u ξ =>
    intro hi j hj
    rw [desc.eq_def (.test u ξ)] at hj
    obtain rfl := mem_singleton_iff.1 hj
    obtain ⟨a, ha1, ha2⟩ := (hg.and (hb _ hi)).exists
    exact ha2.symm.trans (ha1 _ hi)
  | choice D G ih =>
    intro hi j hj
    have hD : ∀ n, ∀ k ∈ desc (D n), Q r f b k := fun n ↦ ih n (hS.dep hi n)
    have hDS : ∀ n, desc (D n) ⊆ S := fun n ↦ hS _ (hS.dep hi n)
    rw [desc.eq_def (.choice D G)] at hj
    rcases hj with rfl | hj
    swap
    · obtain ⟨n, hn⟩ := mem_iUnion.1 hj
      exact hD n j hn
    intro hG
    have h1 : ∀ n, Full (D n) m b := fun n ↦
      RGood.full (S := desc (D n)) (hD n) (desc_trans _) hr (decode_eq hm) _ (mem_desc _)
    have h2 := tendsto_G (β := bk) hG ⟨f, hm⟩ h1 ht
      (hg.mono fun a ha ↦ ⟨⟨_, hmk a⟩, fun n ↦
        ha.full hS hr (decode_eq (hmk a)) _ (hS.dep hi n)⟩)
      (fun n k hk ↦ hb k (hDS n hk))
    have h3 := ((tendsto_const_nhds (x := bval (b (.choice D G)))).sub h2).abs
    rw [← decode_eq hm]
    refine le_of_tendsto h3 ?_
    filter_upwards [hg, hb _ hi] with a ha1 ha2
    have := (show Q r (fk a) (bk a) (.choice D G) from ha1 _ hi) hG
    rwa [decode_eq (hmk a), ← ha2]

theorem rgood_approx {α : Type*} {l : Filter α} {S : Set Bit} {r r' : ℝ} (hS : Closed S)
    (hr : 1 / 2 ≤ r) (hrr : r < r') (hr' : r' < 3 / 4) {m : Code} {m' : α → Code} {f : Fn}
    {fk : α → Fn} {b : Bit → Bool} (hm : Codes m f) (hmk : ∀ a, Codes (m' a) (fk a))
    (ht : Tendsto m' l (𝓝 m)) (hg : RGood S r f b) :
    ∃ bk : α → Bit → Bool, (∀ a, RGood S r' (fk a) (bk a)) ∧
      ∀ i ∈ S, ∀ᶠ a in l, bk a i = b i := by
  have hc : Range fun _ ↦ r' := fun _ ↦ ⟨hr.trans hrr.le, hr'⟩
  refine ⟨fun a ↦ lift tests (fun _ ↦ r') (m' a) (fun _ ↦ false) b, fun a ↦ ?_, ?_⟩
  · rw [← decode_eq (hmk a)]
    exact rgood_tests_lift (hr.trans hrr.le) hr' _ _
  refine lift_tendsto (T := S) closed_tests hc hS ht ?_ ?_ ⟨f, hm⟩
    (hg.full hS (hrr.trans hr') (decode_eq hm)) ?_
  · refine Eventually.of_forall fun a ↦ ⟨⟨_, hmk a⟩, ?_⟩
    rintro i ⟨u, ξ, rfl⟩
    rw [full_test]
    exact fun e ↦ absurd e Bool.false_ne_true
  · rintro i ⟨u, ξ, rfl⟩ hiS
    exact Eventually.of_forall fun _ ↦ (show b (.test u ξ) = false from hg _ hiS).symm
  · intro D G hi _ hG
    rw [decode_eq hm]
    exact ((show Q r f b (.choice D G) from hg _ hi) hG).trans_lt hrr

theorem exists_child {S : Set Bit} {r r' : ℝ} (hS : Closed S) (hr : 1 / 2 ≤ r) (hrr : r < r')
    (hr' : r' < 3 / 4) {f : Fn} {b : Bit → Bool} (hg : RGood S r f b) (s : List ℕ)
    (L : Finset Bit) (hL : ∀ i ∈ L, i ∈ S) :
    ∃ N : ℕ, ∀ g : Fn, (∀ p ∉ cyl (s ++ [N]), g p = f p) →
      ∃ b', RGood S r' g b' ∧ ∀ i ∈ L, b' i = b i := by
  by_contra hcon
  have h : ∀ N : ℕ, ∃ g : Fn, (∀ p ∉ cyl (s ++ [N]), g p = f p) ∧
      ∀ b', RGood S r' g b' → ¬ ∀ i ∈ L, b' i = b i := by
    intro N
    by_contra h
    refine hcon ⟨N, fun g hg' ↦ ?_⟩
    by_contra h'
    exact h ⟨g, hg', fun b' h1 h2 ↦ h' ⟨b', h1, h2⟩⟩
  choose g hgf hgb using h
  have hconv : ∀ p, Tendsto (fun z : ℕ × (ℕ → ℕ) ↦ g z.1 z.2) (atTop ×ˢ 𝓝 p) (𝓝 (f p)) := by
    intro p
    have h0 : Tendsto (fun z : ℕ × (ℕ → ℕ) ↦ f z.2) (atTop ×ˢ 𝓝 p) (𝓝 (f p)) :=
      (f.continuous.tendsto p).comp (tendsto_snd (f := (atTop : Filter ℕ)) (g := 𝓝 p))
    refine h0.congr' ?_
    have h1 : ∀ᶠ q : ℕ → ℕ in 𝓝 p, q s.length = p s.length := by
      have := (continuous_apply (A := fun _ : ℕ ↦ ℕ) s.length).tendsto p
      rwa [nhds_discrete ℕ, tendsto_pure] at this
    filter_upwards [(eventually_gt_atTop (p s.length)).prod_mk h1] with z hz
    refine (hgf z.1 z.2 fun hmem ↦ ?_).symm
    have h2 := hmem s.length (by simp)
    rw [List.getElem_append_right le_rfl] at h2
    simp only [Nat.sub_self, List.getElem_singleton] at h2
    omega
  obtain ⟨m, mk, hm, hmk, ht⟩ := exists_codes_tendsto hconv
  obtain ⟨bk, hbk, hlim⟩ := rgood_approx hS hr hrr hr' hm hmk ht hg
  obtain ⟨N, hN⟩ := ((eventually_all_finset L).2 fun i hi ↦ hlim i (hL i hi)).exists
  exact hgb N _ (hbk N) hN

/-! ### No clopen separation on the product -/

/-- The error allowed at depth `n` of the tree. -/
noncomputable def slack (n : ℕ) : ℝ := 5 / 8 - (1 / 2) ^ n / 8

theorem half_le_slack (n : ℕ) : 1 / 2 ≤ slack n := by
  have : (1 / 2 : ℝ) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  unfold slack
  linarith

theorem slack_le (n : ℕ) : slack n ≤ 5 / 8 := by
  have : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
  unfold slack
  linarith

theorem slack_lt_succ (n : ℕ) : slack n < slack (n + 1) := by
  have : (0 : ℝ) < (1 / 2) ^ n := by positivity
  unfold slack
  rw [pow_succ]
  linarith

/-- Nondecreasing sequences of rationals in the unit interval. -/
def Seq (a : ℕ → ℚ) : Prop := Monotone a ∧ ∀ n, 0 ≤ a n ∧ a n ≤ 1

/-- The value on the `n`-th cylinder of the branch `a`. -/
def prev (a : ℕ → ℚ) : ℕ → ℝ
  | 0 => 0
  | n + 1 => a n

/-- A cylinder, a function and an assignment of bits. -/
structure Node where
  /-- The string of the cylinder. -/
  s : List ℕ
  /-- The current function. -/
  f : Fn
  /-- The current bits. -/
  b : Bit → Bool

/-- The invariant of a node at depth `n`. -/
def Inv (S : Set Bit) (n : ℕ) (nd : Node) : Prop :=
  RGood S (slack n) nd.f nd.b ∧ nd.s.length = n

theorem step_exists {S : Set Bit} (hS : Closed S) (L : Finset Bit) (hL : ∀ i ∈ L, i ∈ S)
    (n : ℕ) (nd : Node) (hnd : Inv S n nd) (t : ℚ) :
    ∃ nd' : Node, Inv S (n + 1) nd' ∧ (∃ N, nd'.s = nd.s ++ [N]) ∧
      (∀ p ∈ cyl nd'.s, (nd'.f p : ℝ) = projIcc (0 : ℝ) 1 zero_le_one t) ∧
      (∀ p ∉ cyl nd'.s, nd'.f p = nd.f p) ∧ ∀ i ∈ L, nd'.b i = nd.b i := by
  classical
  obtain ⟨N, hN⟩ := exists_child hS (half_le_slack n) (slack_lt_succ n)
    ((slack_le _).trans_lt (by norm_num)) hnd.1 nd.s L hL
  let s' := nd.s ++ [N]
  let g : Fn := ⟨(cyl s').piecewise (fun _ ↦ projIcc (0 : ℝ) 1 zero_le_one t) nd.f, by
    refine continuous_piecewise (fun p hp ↦ ?_) continuousOn_const nd.f.continuous.continuousOn
    rw [(isClopen_cyl s').frontier_eq] at hp
    exact hp.elim⟩
  have hgc : ⇑g = (cyl s').piecewise (fun _ ↦ projIcc (0 : ℝ) 1 zero_le_one t) nd.f := rfl
  have hg : ∀ p ∉ cyl s', g p = nd.f p := fun p hp ↦ by
    rw [hgc, piecewise_eq_of_notMem _ _ _ hp]
  obtain ⟨b', hb', hbL⟩ := hN g hg
  refine ⟨⟨s', g, b'⟩, ⟨hb', ?_⟩, ⟨N, rfl⟩, fun p hp ↦ ?_, hg, hbL⟩
  · simp [s', hnd.2]
  · rw [hgc, piecewise_eq_of_mem _ _ _ hp]

/-- The limit of a branch. -/
noncomputable def top (a : ℕ → ℚ) : ℝ := ⨆ n, prev a n

theorem prev_mono {a : ℕ → ℚ} (ha : Seq a) : Monotone (prev a) := by
    refine monotone_nat_of_le_succ fun n ↦ ?_
    cases n with
    | zero =>
      change (0 : ℝ) ≤ (a 0 : ℝ)
      exact_mod_cast (ha.2 0).1
    | succ n =>
      change (a n : ℝ) ≤ (a (n + 1) : ℝ)
      exact_mod_cast ha.1 n.le_succ

theorem prev_le_one {a : ℕ → ℚ} (ha : Seq a) (n : ℕ) : prev a n ≤ 1 := by
  cases n with
  | zero => exact zero_le_one
  | succ n =>
    change (a n : ℝ) ≤ 1
    exact_mod_cast (ha.2 n).2

theorem tendsto_prev {a : ℕ → ℚ} (ha : Seq a) : Tendsto (prev a) atTop (𝓝 (top a)) :=
  tendsto_atTop_ciSup (prev_mono ha) ⟨1, forall_mem_range.2 (prev_le_one ha)⟩

theorem prev_le_top {a : ℕ → ℚ} (ha : Seq a) (n : ℕ) : prev a n ≤ top a :=
  (prev_mono ha).ge_of_tendsto (tendsto_prev ha) n

theorem no_coloring (col : (ℕ → ℚ) → Bool) (h0 : col (fun _ ↦ 0) = false)
    (h1 : ∀ a, Seq a → top a = 1 → col a = true)
    (hcont : ∀ a, Seq a → ∃ N : ℕ, ∃ ε > (0 : ℝ), ∀ d, Seq d → (∀ n < N, d n = a n) →
      (∀ n, |(d n : ℝ) - a n| ≤ ε) → col d = col a) : False := by
  classical
  let Fin' : (ℕ → ℚ) × ℕ → Prop := fun w ↦
    Seq w.1 ∧ 1 ≤ w.2 ∧ (∀ k, w.2 - 1 ≤ k → w.1 k = w.1 (w.2 - 1)) ∧ col w.1 = false
  let Ext : (ℕ → ℚ) × ℕ → (ℕ → ℚ) × ℕ → Prop := fun v w ↦
    Fin' w ∧ v.2 ≤ w.2 ∧ ∀ k < v.2, w.1 k = v.1 k
  let last : (ℕ → ℚ) × ℕ → ℝ := fun w ↦ w.1 (w.2 - 1)
  let R : (ℕ → ℚ) × ℕ → ℝ := fun v ↦ sSup (last '' {w | Ext v w})
  have hbdd : ∀ v, BddAbove (last '' {w | Ext v w}) := by
    intro v
    refine ⟨1, forall_mem_image.2 fun w hw ↦ ?_⟩
    change (w.1 (w.2 - 1) : ℝ) ≤ 1
    exact_mod_cast (hw.1.1.2 _).2
  have hnext : ∀ (k : ℕ) (v : {v // Fin' v}), ∃ w : {w // Fin' w}, v.val.2 + 1 ≤ w.val.2 ∧
      (∀ j < v.val.2, w.val.1 j = v.val.1 j) ∧ R v.val - 1 / (k + 1) < last w.val := by
    intro k v
    have hne : (last '' {w | Ext v.val w}).Nonempty :=
      ⟨_, v.val, ⟨v.property, le_rfl, fun _ _ ↦ rfl⟩, rfl⟩
    have hk0 : (0 : ℝ) < 1 / (k + 1) := by positivity
    obtain ⟨_, ⟨w, hw, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup hne
      (show R v.val - 1 / (k + 1) < R v.val by linarith)
    obtain ⟨⟨hs, h1w, hst, hc⟩, hn, hag⟩ := hw
    have hw2 : w.1 w.2 = w.1 (w.2 - 1) := hst _ (by omega)
    refine ⟨⟨(w.1, w.2 + 1), hs, by omega, fun j hj ↦ ?_, hc⟩, by
      change v.val.2 + 1 ≤ w.2 + 1
      omega, hag, ?_⟩
    · change w.1 j = w.1 (w.2 + 1 - 1)
      change w.2 + 1 - 1 ≤ j at hj
      rw [Nat.add_sub_cancel] at hj ⊢
      rw [hw2]
      exact hst j (by omega)
    · change _ < (w.1 (w.2 + 1 - 1) : ℝ)
      rw [Nat.add_sub_cancel, hw2]
      exact hlt
  have hzseq : Seq fun _ ↦ (0 : ℚ) := ⟨monotone_const, fun _ ↦ ⟨le_rfl, zero_le_one⟩⟩
  have hz : Fin' (fun _ ↦ 0, 1) := ⟨hzseq, le_rfl, fun _ _ ↦ rfl, h0⟩
  choose nx hnx1 hnx2 hnx3 using hnext
  let st : ℕ → {v // Fin' v} := fun k ↦ Nat.rec (motive := fun _ ↦ {v // Fin' v})
    ⟨_, hz⟩ (fun k v ↦ nx k v) k
  have hlen : ∀ k, k + 1 ≤ (st k).val.2 := by
    intro k
    induction k with
    | zero => exact le_rfl
    | succ k ih => exact (Nat.succ_le_succ ih).trans (hnx1 k (st k))
  have hagree : ∀ k m, k ≤ m → ∀ j < (st k).val.2, (st m).val.1 j = (st k).val.1 j := by
    intro k m hkm
    have hlm : Monotone fun k ↦ (st k).val.2 := monotone_nat_of_le_succ fun k ↦
      (Nat.le_succ _).trans (hnx1 k (st k))
    induction hkm with
    | refl => exact fun _ _ ↦ rfl
    | step hkm ih =>
      rename_i m
      intro j hj
      rw [← ih j hj]
      exact hnx2 m (st m) j (hj.trans_le (hlm hkm))
  let a : ℕ → ℚ := fun i ↦ (st i).val.1 i
  have haeq : ∀ k j, j < (st k).val.2 → a j = (st k).val.1 j := by
    intro k j hj
    rcases le_total k j with h | h
    · exact hagree k j h j hj
    · exact (hagree j k h j (lt_of_lt_of_le j.lt_succ_self (hlen j))).symm
  have ha : Seq a := by
    refine ⟨fun i j hij ↦ ?_, fun i ↦ (st i).property.1.2 i⟩
    have hj : j < (st j).val.2 := lt_of_lt_of_le j.lt_succ_self (hlen j)
    rw [haeq j i (hij.trans_lt hj), haeq j j hj]
    exact (st j).property.1.1 hij
  have hlast : ∀ k, last (st k).val = (a ((st k).val.2 - 1) : ℝ) := fun k ↦ by
    have := hlen k
    exact congrArg (fun q : ℚ ↦ (q : ℝ)) (haeq k _ (by omega)).symm
  have hale : ∀ n, (a n : ℝ) ≤ top a := fun n ↦ prev_le_top ha (n + 1)
  have hasup : Tendsto (fun n ↦ (a n : ℝ)) atTop (𝓝 (top a)) :=
    (tendsto_prev ha).comp (tendsto_add_atTop_nat 1)
  have hlastt : Tendsto (fun k ↦ last (st k).val) atTop (𝓝 (top a)) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le hasup tendsto_const_nhds (fun k ↦ ?_)
      fun k ↦ (hlast k).trans_le (hale _)
    change (a k : ℝ) ≤ last (st k).val
    rw [hlast]
    have := hlen k
    exact_mod_cast ha.1 (show k ≤ (st k).val.2 - 1 by omega)
  have hclose : ∀ k j, |((st k).val.1 j : ℝ) - a j| ≤ top a - last (st k).val := by
    intro k j
    have htl : last (st k).val ≤ top a := (hlast k).trans_le (hale _)
    by_cases hj : j < (st k).val.2
    · rw [haeq k j hj, sub_self, abs_zero]
      linarith
    · have hkk := hlen k
      have h1 : (st k).val.1 j = (st k).val.1 ((st k).val.2 - 1) :=
        (st k).property.2.2.1 j (by omega)
      have h2 : last (st k).val ≤ (a j : ℝ) := by
        rw [hlast]
        exact_mod_cast ha.1 (show (st k).val.2 - 1 ≤ j by omega)
      have h3 := hale j
      rw [h1]
      change |last (st k).val - (a j : ℝ)| ≤ _
      rw [abs_le]
      constructor <;> linarith
  obtain ⟨N, ε, hε, hN⟩ := hcont a ha
  have hsmall : ∀ δ > (0 : ℝ), ∀ᶠ k in atTop, top a - last (st k).val < δ := by
    intro δ hδ
    filter_upwards [hlastt.eventually_const_lt (show top a - δ < top a by linarith)] with k hk
    linarith
  have hcola : col a = false := by
    obtain ⟨k, hk1, hk2⟩ := ((hsmall ε hε).and (eventually_ge_atTop N)).exists
    have hkk := hlen k
    rw [← hN (st k).val.1 (st k).property.1
      (fun n hn ↦ (haeq k n (by omega)).symm) fun n ↦ (hclose k n).trans hk1.le]
    exact (st k).property.2.2.2
  have ht1 : top a < 1 := by
    refine lt_of_le_of_ne (ciSup_le (prev_le_one ha)) fun h ↦ ?_
    exact Bool.false_ne_true (hcola.symm.trans (h1 a ha h))
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show top a < min 1 (top a + ε / 2) from
    lt_min ht1 (by linarith))
  have hq01 : q ≤ 1 := by exact_mod_cast (hq2.trans_le (min_le_left _ _)).le
  have hqε := hq2.trans_le (min_le_right _ _)
  have hinvk : ∀ᶠ k : ℕ in atTop, 1 / ((k : ℝ) + 1) < q - top a :=
    tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const (by linarith)
  obtain ⟨k, ⟨hk1, hk2⟩, hk3⟩ :=
    (((hsmall (ε / 2) (by linarith)).and (eventually_ge_atTop N)).and hinvk).exists
  have hkk := hlen k
  let n := (st k).val.2
  let w : ℕ → ℚ := fun j ↦ if j < n then (st k).val.1 j else q
  have hwlt : ∀ j < n, w j = (st k).val.1 j := fun j hj ↦ ite_eq_left hj
  have hwge : ∀ j, ¬ j < n → w j = q := fun j hj ↦ ite_eq_right hj
  have hbelow : ∀ j < n, ((st k).val.1 j : ℝ) ≤ top a := fun j hj ↦ by
    rw [← haeq k j hj]
    exact hale j
  have hw : Seq w := by
    refine ⟨fun i j hij ↦ ?_, fun i ↦ ?_⟩
    · by_cases hj : j < n
      · rw [hwlt i (hij.trans_lt hj), hwlt j hj]
        exact (st k).property.1.1 hij
      · rw [hwge j hj]
        by_cases hi : i < n
        · rw [hwlt i hi]
          exact_mod_cast (hbelow i hi).trans hq1.le
        · rw [hwge i hi]
    · by_cases hi : i < n
      · rw [hwlt i hi]
        exact (st k).property.1.2 i
      · rw [hwge i hi]
        have : (0 : ℝ) ≤ top a := prev_le_top ha 0
        exact ⟨by exact_mod_cast this.trans hq1.le, hq01⟩
  have hNn : N ≤ n := by omega
  have hwcol : col w = col a := by
    refine hN w hw (fun j hj ↦ ?_) fun j ↦ ?_
    · have hjn : j < n := hj.trans_le hNn
      rw [hwlt j hjn, haeq k j hjn]
    · by_cases hj : j < n
      · rw [hwlt j hj, ← haeq k j hj, sub_self, abs_zero]
        exact hε.le
      · rw [hwge j hj]
        have h2 : last (st k).val ≤ (a j : ℝ) := by
          rw [hlast]
          exact_mod_cast ha.1 (show (st k).val.2 - 1 ≤ j by omega)
        have h3 := hale j
        rw [abs_le]
        constructor <;> linarith
  have hwlast : last (w, n + 1) = q := by
    change (w (n + 1 - 1) : ℝ) = q
    rw [Nat.add_sub_cancel, hwge n (lt_irrefl _)]
  have hext : Ext (st k).val (w, n + 1) := by
    refine ⟨⟨hw, Nat.le_add_left 1 n, fun j hj ↦ ?_, hwcol.trans hcola⟩, Nat.le_succ n, hwlt⟩
    change w j = w (n + 1 - 1)
    change n + 1 - 1 ≤ j at hj
    rw [Nat.add_sub_cancel] at hj ⊢
    rw [hwge j (not_lt.2 hj), hwge n (lt_irrefl _)]
  have hR : (q : ℝ) ≤ R (st k).val := le_csSup (hbdd _) ⟨_, hext, hwlast⟩
  have h2 : R (st k).val - 1 / (k + 1) < last (st (k + 1)).val := hnx3 k (st k)
  have h3 : last (st (k + 1)).val ≤ top a := (hlast (k + 1)).trans_le (hale _)
  linarith

theorem exists_support (h : Xset × (ℕ → ℕ) → Bool) (hh : Continuous h) :
    ∃ S : Set Bit, Closed S ∧ S.Countable ∧ S.Nonempty ∧ ∀ x x' : Xset, fX x = fX x' →
      (∀ i ∈ S, x.val i = x'.val i) → ∀ p, h (x, p) = h (x', p) := by
  classical
  obtain ⟨Dn, hDc, hDd⟩ := exists_countable_dense (ℕ → ℕ)
  have hcap : ∀ p : ℕ → ℕ, ∃ S : Set Bit, Closed S ∧ S.Countable ∧ S.Nonempty ∧
      ∀ x x' : Xset, fX x = fX x' → (∀ i ∈ S, x.val i = x'.val i) →
        bval (h (x, p)) = bval (h (x', p)) :=
    fun p ↦ capture (fun x ↦ bval (h (x, p)))
      ((continuous_of_discreteTopology (f := bval)).comp
        (hh.comp (continuous_id.prodMk continuous_const)))
  choose Sp hSp hSpc hSpne hSpcap using hcap
  let S : Set Bit := cl (⋃ p ∈ Dn, Sp p)
  have hS : Closed S := closed_cl _
  have hSc : S.Countable := countable_cl (hDc.biUnion fun p _ ↦ hSpc p)
  have hSne : S.Nonempty := by
    obtain ⟨p, hp⟩ := hDd.nonempty
    obtain ⟨i, hi⟩ := hSpne p
    exact ⟨i, subset_cl _ (mem_biUnion hp hi)⟩
  refine ⟨S, hS, hSc, hSne, ?_⟩
  have hsame : ∀ x x' : Xset, fX x = fX x' → (∀ i ∈ S, x.val i = x'.val i) →
      ∀ p, h (x, p) = h (x', p) := by
    intro x x' hf hx p
    have hc : IsClosed {p | h (x, p) = h (x', p)} :=
      isClosed_eq (hh.comp (continuous_const.prodMk continuous_id))
        (hh.comp (continuous_const.prodMk continuous_id))
    have hsub : Dn ⊆ {p | h (x, p) = h (x', p)} := by
      intro q hq
      have := hSpcap q x x' hf fun i hi ↦ hx i (subset_cl _ (mem_biUnion hq hi))
      change h (x, q) = h (x', q)
      revert this
      cases h (x, q) <;> cases h (x', q) <;> simp [bval]
    exact hc.closure_subset_iff.2 hsub (hDd p)
  exact hsame

theorem eventually_eq_of_tendsto {S : Set Bit} (hS : Closed S) (hSc : S.Countable)
    {h : Xset × (ℕ → ℕ) → Bool} (hh : Continuous h)
    (hsame : ∀ x x' : Xset, fX x = fX x' → (∀ i ∈ S, x.val i = x'.val i) →
      ∀ p, h (x, p) = h (x', p))
    (x : Xset) (p : ℕ → ℕ) (m : Code) (hm : m ∈ M) (hx : dec x.val = m)
    (mk : ℕ → Code) (bk : ℕ → Bit → Bool) (pk : ℕ → ℕ → ℕ) (xk : ℕ → Xset)
    (hmk : Tendsto mk atTop (𝓝 m)) (hbk : ∀ k, mk k ∈ M ∧ ∀ i ∈ S, Full i (mk k) (bk k))
    (hb : ∀ i ∈ S, ∀ᶠ k in atTop, bk k i = x.val i) (hp : Tendsto pk atTop (𝓝 p))
    (hxk : ∀ k, fX (xk k) = decode (mk k) ∧ ∀ i ∈ S, (xk k).val i = bk k i) :
    ∀ᶠ k in atTop, h (xk k, pk k) = h (x, p) := by
    have hV : h ⁻¹' {h (x, p)} ∈ 𝓝 (x, p) :=
      ((isOpen_discrete _).preimage hh).mem_nhds rfl
    obtain ⟨U, hU, W, hW, hUW⟩ := mem_nhds_prod_iff.1 hV
    obtain ⟨E, hE⟩ := exists_finset_of_mem_nhds hU
    obtain ⟨y, hy, hyx⟩ := realise_tendsto (l := atTop) (T := cl E) hS hSc (closed_cl _)
      (countable_cl E.finite_toSet.countable) x hm (fun u e ↦ hx ▸ e) hmk
      (Eventually.of_forall hbk) hb
    have h2 : ∀ᶠ k in atTop, ∀ j ∈ E, (y k).val j = x.val j :=
      (eventually_all_finset E).2 fun j hj ↦ hyx j (subset_cl _ hj)
    filter_upwards [h2, hy, hp.eventually_mem hW] with k hk1 hk2 hk3
    have h3 : h (y k, pk k) = h (x, p) := hUW ⟨hE _ hk1, hk3⟩
    rw [← h3]
    refine hsame _ _ ?_ (fun i hi ↦ ?_) _
    · rw [(hxk k).1, ← hk2.1]
      rfl
    · rw [(hxk k).2 i hi, hk2.2 i hi]

/-- A tree of modifications which preserves the bits in `L n` below depth `n`. -/
structure Tree (S : Set Bit) (L : ℕ → Finset Bit) where
  /-- The node reached by a branch. -/
  node : (ℕ → ℚ) → ℕ → Node
  /-- Each node satisfies the invariant. -/
  inv : ∀ a n, Inv S n (node a n)
  /-- The function at the root is zero. -/
  root : ∀ a p, (node a 0).f p = 0
  /-- A node depends on the earlier entries only. -/
  pre : ∀ (a d : ℕ → ℚ) (n : ℕ), (∀ k < n, d k = a k) → node d n = node a n
  /-- Cylinders shrink one step at a time. -/
  app : ∀ a n, ∃ N, (node a (n + 1)).s = (node a n).s ++ [N]
  /-- The new value on the child cylinder. -/
  inner : ∀ a n, ∀ p ∈ cyl (node a (n + 1)).s,
    ((node a (n + 1)).f p : ℝ) = projIcc (0 : ℝ) 1 zero_le_one (a n)
  /-- Nothing changes outside the child cylinder. -/
  outer : ∀ a n, ∀ p ∉ cyl (node a (n + 1)).s, (node a (n + 1)).f p = (node a n).f p
  /-- The listed bits are preserved. -/
  keep : ∀ a n, ∀ i ∈ L n, (node a (n + 1)).b i = (node a n).b i

theorem exists_tree {S : Set Bit} (hS : Closed S) (L : ℕ → Finset Bit)
    (hL : ∀ n, ∀ i ∈ L n, i ∈ S) : Nonempty (Tree S L) := by
  classical
  obtain ⟨broot, hbroot⟩ := exists_rgood S (ContinuousMap.const (ℕ → ℕ) (0 : unitInterval))
  have hroot : Inv S 0 ⟨[], ContinuousMap.const _ 0, broot⟩ := by
    refine ⟨?_, rfl⟩
    rwa [show slack 0 = 1 / 2 by norm_num [slack]]
  choose next hinv happ hin hout hkeep using fun n (nd : {nd // Inv S n nd}) (t : ℚ) ↦
    step_exists hS (L n) (hL n) n nd.val nd.property t
  let node : (ℕ → ℚ) → (n : ℕ) → {nd // Inv S n nd} := fun a n ↦
    Nat.rec (motive := fun n ↦ {nd // Inv S n nd}) ⟨_, hroot⟩
      (fun n nd ↦ ⟨next n nd (a n), hinv n nd (a n)⟩) n
  have hpre : ∀ (a d : ℕ → ℚ) (n : ℕ), (∀ k < n, d k = a k) → node d n = node a n := by
    intro a d n
    induction n with
    | zero => exact fun _ ↦ rfl
    | succ n ih =>
      intro hk
      have e1 := ih fun k hk' ↦ hk k (hk'.trans n.lt_succ_self)
      apply Subtype.ext
      change next n (node d n) (d n) = next n (node a n) (a n)
      rw [e1, hk n n.lt_succ_self]
  exact ⟨{
    node := fun a n ↦ (node a n).val
    inv := fun a n ↦ (node a n).property
    root := fun _ _ ↦ rfl
    pre := fun a d n h ↦ congrArg Subtype.val (hpre a d n h)
    app := fun a n ↦ happ n (node a n) (a n)
    inner := fun a n ↦ hin n (node a n) (a n)
    outer := fun a n ↦ hout n (node a n) (a n)
    keep := fun a n ↦ hkeep n (node a n) (a n) }⟩

theorem tree_limit {S L} (T : Tree S L) {a : ℕ → ℚ} (ha : Seq a) :
    ∃ (f : Fn) (p : ℕ → ℕ), (∀ n, p ∈ cyl (T.node a n).s) ∧ (f p : ℝ) = top a ∧
      (∀ n, ∀ q ∉ cyl (T.node a n).s, f q = (T.node a n).f q) ∧
      (∀ n, ∀ q ∈ cyl (T.node a n).s, prev a n ≤ f q ∧ (f q : ℝ) ≤ top a) ∧
      TendstoUniformly (fun n q ↦ ((T.node a n).f q : ℝ)) (fun q ↦ (f q : ℝ)) atTop := by
  classical
  have hslen : ∀ n, (T.node a n).s.length = n := fun n ↦ (T.inv a n).2
  have hcylsub : ∀ n m, n ≤ m → cyl (T.node a m).s ⊆ cyl (T.node a n).s := by
    intro n m hnm
    induction hnm with
    | refl => exact Subset.rfl
    | step _ ih =>
      rename_i m _
      refine Subset.trans (show cyl (T.node a (m + 1)).s ⊆ cyl (T.node a m).s from
        fun p hp i hi ↦ ?_) ih
      obtain ⟨N, hN⟩ := T.app a m
      have hi' : i < (T.node a (m + 1)).s.length := by
        rw [hslen] at hi ⊢
        omega
      have := hp i hi'
      rwa [List.getElem_of_eq hN, List.getElem_append_left hi] at this
  let fn : ℕ → (ℕ → ℕ) → ℝ := fun n p ↦ (T.node a n).f p
  have hclamp : ∀ n, (projIcc (0 : ℝ) 1 zero_le_one (a n) : ℝ) = prev a (n + 1) := by
    intro n
    have : (a n : ℝ) ∈ Icc (0 : ℝ) 1 :=
      ⟨by exact_mod_cast (ha.2 n).1, by exact_mod_cast (ha.2 n).2⟩
    rw [projIcc_of_mem _ this]
    rfl
  have honcyl : ∀ n, ∀ p ∈ cyl (T.node a n).s, fn n p = prev a n := by
    intro n p hp
    cases n with
    | zero => exact congrArg Subtype.val (T.root a p)
    | succ n => exact (T.inner a n p hp).trans (hclamp n)
  have hstep : ∀ n p,
      (p ∈ cyl (T.node a (n + 1)).s ∧ fn (n + 1) p = prev a (n + 1)) ∨
      (p ∉ cyl (T.node a (n + 1)).s ∧ fn (n + 1) p = fn n p) := by
    intro n p
    by_cases hp : p ∈ cyl (T.node a (n + 1)).s
    · exact Or.inl ⟨hp, honcyl _ p hp⟩
    · exact Or.inr ⟨hp, congrArg Subtype.val (T.outer a n p hp)⟩
  have hbounds : ∀ n m, n ≤ m → ∀ p,
      fn n p ≤ fn m p ∧ fn m p - fn n p ≤ prev a m - prev a n ∧
        (p ∉ cyl (T.node a n).s → fn m p = fn n p) := by
    intro n m hnm p
    induction hnm with
    | refl => simp
    | step hnm ih =>
      rename_i m
      have hmono := prev_mono ha m.le_succ
      rcases hstep m p with ⟨hp, hv⟩ | ⟨-, hv⟩
      · have hpm := hcylsub m (m + 1) m.le_succ hp
        have hm := honcyl m p hpm
        rw [hm] at ih
        refine ⟨?_, ?_, fun hn ↦ absurd (hcylsub n m hnm hpm) hn⟩
        · rw [hv]
          exact ih.1.trans hmono
        · rw [hv]
          linarith [ih.2.1]
      · rw [hv]
        exact ⟨ih.1, ih.2.1.trans (by linarith), ih.2.2⟩
  let lf : (ℕ → ℕ) → ℝ := fun p ↦ ⨆ n, fn n p
  have hfnm : ∀ p, Monotone fun n ↦ fn n p := fun p n m hnm ↦
    (hbounds n m hnm p).1
  have hfn01 : ∀ n p, fn n p ∈ Icc (0 : ℝ) 1 := fun n p ↦ ((T.node a n).f p).property
  have hlf : ∀ p, Tendsto (fun n ↦ fn n p) atTop (𝓝 (lf p)) := fun p ↦
    tendsto_atTop_ciSup (hfnm p) ⟨1, forall_mem_range.2 fun n ↦ (hfn01 n p).2⟩
  have hgap : ∀ n p, fn n p ≤ lf p ∧ lf p - fn n p ≤ top a - prev a n := by
    intro n p
    refine ⟨(hfnm p).ge_of_tendsto (hlf p) n, ?_⟩
    refine le_of_tendsto_of_tendsto ((hlf p).sub_const _) ((tendsto_prev ha).sub_const _) ?_
    filter_upwards [eventually_ge_atTop n] with m hm
    exact (hbounds n m hm p).2.1
  have hunif : TendstoUniformly fn lf atTop := by
    refine Metric.tendstoUniformly_iff.2 fun ε hε ↦ ?_
    filter_upwards [(tendsto_prev ha).eventually_const_lt (show top a - ε < top a by linarith)]
      with n hn p
    have := hgap n p
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [this.1, this.2]
  have hlfc : Continuous lf :=
    hunif.continuous (Frequently.of_forall fun n ↦
      continuous_subtypeVal.comp (T.node a n).f.continuous)
  have hlf01 : ∀ p, lf p ∈ Icc (0 : ℝ) 1 := fun p ↦
    isClosed_Icc.mem_of_tendsto (hlf p) (Eventually.of_forall fun n ↦ hfn01 n p)
  let pt : ℕ → ℕ := fun k ↦ (T.node a (k + 1)).s.getD k 0
  have hgetD : ∀ (l : List ℕ) (j : ℕ) (hj : j < l.length), l.getD j 0 = l[j] := by
    intro l j hj
    simp [hj]
  have hpt : ∀ n, pt ∈ cyl (T.node a n).s := by
    intro n i hi
    rw [hslen] at hi
    have hi1 : i < (T.node a (i + 1)).s.length := by
      rw [hslen]
      omega
    change (T.node a (i + 1)).s.getD i 0 = _
    rw [hgetD _ _ hi1]
    have hmem : ∀ q ∈ cyl (T.node a n).s, q i = (T.node a (i + 1)).s[i] := fun q hq ↦
      hcylsub (i + 1) n (by omega) hq i hi1
    have hq : (fun j ↦ (T.node a n).s.getD j 0) ∈ cyl (T.node a n).s := fun j hj ↦
      hgetD _ _ hj
    rw [← hmem _ hq]
    exact hgetD _ _ _
  have hlfpt : lf pt = top a := by
    refine tendsto_nhds_unique (hlf pt) ((tendsto_prev ha).congr fun n ↦ ?_)
    exact (honcyl n _ (hpt n)).symm
  refine ⟨⟨fun p ↦ ⟨lf p, hlf01 p⟩, hlfc.subtype_mk _⟩, pt, hpt, hlfpt, fun n q hq ↦ ?_,
    fun n q hq ↦ ⟨?_, ?_⟩, hunif⟩
  · refine Subtype.ext (tendsto_nhds_unique (hlf q) (tendsto_const_nhds.congr' ?_))
    filter_upwards [eventually_ge_atTop n] with m hm
    exact ((hbounds n m hm q).2.2 hq).symm
  · exact (honcyl n q hq).symm.trans_le (hgap n q).1
  · refine le_of_tendsto' (hlf q) fun m ↦ ?_
    exact (hfnm q (le_max_left m n)).trans
      (by
        have h1 := (hbounds n (max m n) (le_max_right _ _) q).2.1
        have h2 := honcyl n q hq
        linarith [prev_le_top ha (max m n)])

theorem tendsto_of_uniform (f : Fn) (ak : ℕ → Fn)
    (hak : TendstoUniformly (fun k p ↦ (ak k p : ℝ)) (fun p ↦ (f p : ℝ)) atTop) (p : ℕ → ℕ) :
    Tendsto (fun z : ℕ × (ℕ → ℕ) ↦ ak z.1 z.2) (atTop ×ˢ 𝓝 p) (𝓝 (f p)) := by
    refine Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    have h1 := Metric.tendstoUniformly_iff.1 hak (ε / 2) (half_pos hε)
    have h2 := Metric.tendsto_nhds.1 (f.continuous.tendsto p) (ε / 2) (half_pos hε)
    filter_upwards [h1.prod_mk h2] with z hz
    have h3 : dist (ak z.1 z.2) (f z.2) < ε / 2 := by
      rw [dist_comm]
      exact hz.1 z.2
    linarith [dist_triangle (ak z.1 z.2) (f z.2) (f p), hz.2]

theorem no_separator (h : Xset × (ℕ → ℕ) → Bool) (hh : Continuous h)
    (h0 : ∀ x p, (fX x p : ℝ) = 0 → h (x, p) = false)
    (h1 : ∀ x p, (fX x p : ℝ) = 1 → h (x, p) = true) : False := by
  classical
  obtain ⟨S, hS, hSc, hSne, hsame⟩ := exists_support h hh
  obtain ⟨e, he⟩ := hSc.exists_eq_range hSne
  have heS : ∀ n, e n ∈ S := fun n ↦ he ▸ mem_range_self n
  let L : ℕ → Finset Bit := fun n ↦ (Finset.range n).image e
  have hL : ∀ n, ∀ i ∈ L n, i ∈ S := by
    intro n i hi
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hi
    exact heS k
  obtain ⟨T⟩ := exists_tree hS L hL
  have hlim : ∀ a, ∃ (f : Fn) (p : ℕ → ℕ), Seq a → (∀ n, p ∈ cyl (T.node a n).s) ∧
      (f p : ℝ) = top a ∧ (∀ n, ∀ q ∉ cyl (T.node a n).s, f q = (T.node a n).f q) ∧
      (∀ n, ∀ q ∈ cyl (T.node a n).s, prev a n ≤ f q ∧ (f q : ℝ) ≤ top a) ∧
      TendstoUniformly (fun n q ↦ ((T.node a n).f q : ℝ)) (fun q ↦ (f q : ℝ)) atTop := by
    intro a
    by_cases ha : Seq a
    · obtain ⟨f, p, h⟩ := tree_limit T ha
      exact ⟨f, p, fun _ ↦ h⟩
    · exact ⟨ContinuousMap.const _ 0, fun _ ↦ 0, fun h ↦ absurd h ha⟩
  choose F pt hF using hlim
  let bb : (ℕ → ℚ) → Bit → Bool := fun a j ↦
    if hj : ∃ k, e k = j then (T.node a (Nat.find hj + 1)).b j else false
  have hstab : ∀ a k m, k + 1 ≤ m → (T.node a m).b (e k) = (T.node a (k + 1)).b (e k) := by
    intro a k m hm
    induction hm with
    | refl => rfl
    | step hm ih =>
      rename_i m
      rw [← ih]
      exact T.keep a m _ (Finset.mem_image.2 ⟨k, Finset.mem_range.2 hm, rfl⟩)
  have hbb : ∀ a k m, k + 1 ≤ m → (T.node a m).b (e k) = bb a (e k) := by
    intro a k m hm
    have hj : ∃ k', e k' = e k := ⟨k, rfl⟩
    have h2 : Nat.find hj ≤ k := Nat.find_min' hj rfl
    have h3 := Nat.find_spec hj
    change _ = dite _ _ _
    rw [dite_eq_left hj, hstab a k m hm, ← hstab a k (k + 1) le_rfl]
    have h4 := hstab a (Nat.find hj) (k + 1) (by omega)
    rwa [h3] at h4
  have hbbS : ∀ a, ∀ j ∈ S, ∀ᶠ n in atTop, (T.node a n).b j = bb a j := by
    intro a j hj
    rw [he] at hj
    obtain ⟨k, rfl⟩ := hj
    filter_upwards [eventually_ge_atTop (k + 1)] with n hn
    exact hbb a k n hn
  have hFgood : ∀ a, Seq a → RGood S (5 / 8) (F a) (bb a) := by
    intro a ha
    obtain ⟨m, mk, hm, hmk, ht⟩ :=
      exists_codes_tendsto (tendsto_of_uniform (F a) _ (hF a ha).2.2.2.2)
    exact rgood_limit hS (by norm_num) hm hmk ht
      (Eventually.of_forall fun n i hi ↦ by
        have h := (T.inv a n).1 i hi
        cases i with
        | test u ξ => exact h
        | choice D G => exact fun hG ↦ (h hG).trans (slack_le n))
      (hbbS a)
  have hrep : ∀ a, Seq a → ∀ m, Codes m (F a) →
      ∃ x : Xset, dec x.val = m ∧ ∀ i ∈ S, x.val i = bb a i := fun a ha m hm ↦
    realise hS hSc ⟨_, hm⟩ ((hFgood a ha).full hS (by norm_num) (decode_eq hm))
  have hrep' : ∀ a, ∃ x : Xset, Seq a → fX x = F a ∧ ∀ i ∈ S, x.val i = bb a i := by
    intro a
    by_cases ha : Seq a
    · obtain ⟨m, hm⟩ := exists_code (F a)
      obtain ⟨x, hx1, hx2⟩ := hrep a ha m hm
      refine ⟨x, fun _ ↦ ⟨?_, hx2⟩⟩
      rw [fX, hx1]
      exact decode_eq hm
    · obtain ⟨m, hm⟩ := exists_code (ContinuousMap.const (ℕ → ℕ) (0 : unitInterval))
      obtain ⟨x, -⟩ := realise (S := ∅) (b := fun _ ↦ false) (fun _ h ↦ h.elim)
        countable_empty ⟨_, hm⟩ (fun _ h ↦ h.elim)
      exact ⟨x, fun h ↦ absurd h ha⟩
  choose xx hxx using hrep'
  let col : (ℕ → ℚ) → Bool := fun a ↦ h (xx a, pt a)
  have hval : ∀ a, Seq a → (fX (xx a) (pt a) : ℝ) = top a := by
    intro a ha
    rw [(hxx a ha).1]
    exact (hF a ha).2.1
  refine no_coloring col (h0 _ _ ?_) (fun a ha htop ↦ h1 _ _ ((hval a ha).trans htop)) ?_
  · have hz : Seq fun _ ↦ (0 : ℚ) := ⟨monotone_const, fun _ ↦ ⟨le_rfl, zero_le_one⟩⟩
    rw [hval _ hz]
    have : prev (fun _ ↦ (0 : ℚ)) = fun _ ↦ (0 : ℝ) := by
      funext n
      cases n <;> simp [prev]
    simp [top, this]
  · intro a ha
    by_contra hcon
    have hbad : ∀ k : ℕ, ∃ d, Seq d ∧ (∀ n < k, d n = a n) ∧
        (∀ n, |(d n : ℝ) - a n| ≤ 1 / (k + 1)) ∧ col d ≠ col a := by
      intro k
      by_contra h
      refine hcon ⟨k, 1 / (k + 1), by positivity, fun d h1 h2 h3 ↦ ?_⟩
      by_contra h4
      exact h ⟨d, h1, h2, h3, h4⟩
    choose d hd hdp hdu hdc using hbad
    have htopd : ∀ k, top (d k) ≤ top a + 1 / (k + 1) := by
      intro k
      refine ciSup_le fun n ↦ ?_
      have hle : prev a n ≤ top a := prev_le_top ha n
      cases n with
      | zero =>
        have : (0 : ℝ) ≤ 1 / (k + 1) := by positivity
        change (0 : ℝ) ≤ _
        change (0 : ℝ) ≤ top a at hle
        linarith
      | succ n =>
        have h1 := (abs_le.1 (hdu k n)).2
        change (d k n : ℝ) ≤ _
        change (a n : ℝ) ≤ top a at hle
        linarith
    have hdist : ∀ k p, |(F (d k) p : ℝ) - F a p| ≤ top a - prev a k + 1 / (k + 1) := by
      intro k p
      have hnode : T.node (d k) k = T.node a k := T.pre a (d k) k (hdp k)
      have hpk : prev (d k) k = prev a k := by
        cases k with
        | zero => rfl
        | succ k => exact congrArg (fun q : ℚ ↦ (q : ℝ)) (hdp _ k k.lt_succ_self)
      have hk0 : (0 : ℝ) ≤ 1 / (k + 1) := by positivity
      have hta : prev a k ≤ top a := prev_le_top ha k
      by_cases hp : p ∈ cyl (T.node a k).s
      · have g1 := (hF a ha).2.2.2.1 k p hp
        have g2 := (hF (d k) (hd k)).2.2.2.1 k p (hnode ▸ hp)
        rw [hpk] at g2
        have := htopd k
        rw [abs_le]
        constructor <;> linarith [g1.1, g1.2, g2.1, g2.2]
      · rw [(hF a ha).2.2.1 k p hp, (hF (d k) (hd k)).2.2.1 k p (hnode ▸ hp), hnode, sub_self,
          abs_zero]
        linarith
    have hu : TendstoUniformly (fun k p ↦ (F (d k) p : ℝ)) (fun p ↦ (F a p : ℝ)) atTop := by
      refine Metric.tendstoUniformly_iff.2 fun ε hε ↦ ?_
      have h1 : Tendsto (fun k : ℕ ↦ top a - prev a k + 1 / ((k : ℝ) + 1)) atTop
          (𝓝 (top a - top a + 0)) :=
        (tendsto_const_nhds.sub (tendsto_prev ha)).add tendsto_one_div_add_atTop_nhds_zero_nat
      rw [sub_self, add_zero] at h1
      filter_upwards [h1.eventually_lt_const hε] with k hk p
      rw [Real.dist_eq, abs_sub_comm]
      exact (hdist k p).trans_lt hk
    obtain ⟨m, mk, hm, hmk, ht⟩ := exists_codes_tendsto (tendsto_of_uniform (F a) _ hu)
    obtain ⟨x, hx1, hx2⟩ := hrep a ha m hm
    have hxf : fX x = F a := by
      rw [fX, hx1]
      exact decode_eq hm
    have hxp : h (x, pt a) = col a := by
      refine hsame _ _ (hxf.trans (hxx a ha).1.symm) (fun i hi ↦ ?_) _
      rw [hx2 i hi, (hxx a ha).2 i hi]
    have hptd : Tendsto (fun k ↦ pt (d k)) atTop (𝓝 (pt a)) := by
      refine tendsto_pi_nhds.2 fun i ↦ ?_
      rw [nhds_discrete ℕ, tendsto_pure]
      filter_upwards [eventually_ge_atTop (i + 1)] with k hk
      have hnode : T.node (d k) (i + 1) = T.node a (i + 1) :=
        T.pre a (d k) (i + 1) fun n hn ↦ hdp k n (hn.trans_le hk)
      have hi : i < (T.node a (i + 1)).s.length := by
        rw [(T.inv a (i + 1)).2]
        exact i.lt_succ_self
      have h1 := (hF (d k) (hd k)).1 (i + 1)
      rw [hnode] at h1
      exact (h1 i hi).trans ((hF a ha).1 (i + 1) i hi).symm
    have hbd : ∀ i ∈ S, ∀ᶠ k in atTop, bb (d k) i = x.val i := by
      intro i hi
      rw [hx2 i hi]
      rw [he] at hi
      obtain ⟨j, rfl⟩ := hi
      filter_upwards [eventually_ge_atTop (j + 1)] with k hk
      have : T.node (d k) (j + 1) = T.node a (j + 1) :=
        T.pre a (d k) (j + 1) fun n hn ↦ hdp k n (hn.trans_le hk)
      rw [← hbb (d k) j (j + 1) le_rfl, ← hbb a j (j + 1) le_rfl, this]
    have hev := eventually_eq_of_tendsto hS hSc hh hsame x (pt a) m ⟨_, hm⟩ hx1
      mk (fun k ↦ bb (d k)) (fun k ↦ pt (d k))
      (fun k ↦ xx (d k)) ht
      (fun k ↦ ⟨⟨_, hmk k⟩, (hFgood _ (hd k)).full hS (by norm_num) (decode_eq (hmk k))⟩)
      hbd hptd (fun k ↦ ⟨(hxx _ (hd k)).1.trans (decode_eq (hmk k)).symm, (hxx _ (hd k)).2⟩)
    obtain ⟨k, hk⟩ := hev.exists
    exact hdc k (hk.trans hxp)

theorem not_coveringDimLe_zero : ¬ CoveringDimLe 0 (StoneCech (Xset × (ℕ → ℕ))) := by
  classical
  intro hdim
  have hb : Continuous fun z : Xset × (ℕ → ℕ) ↦ fX z.1 z.2 := continuous_evalX
  let E := stoneCechExtend hb
  have hE : Continuous E := continuous_stoneCechExtend hb
  have hEv : Continuous fun w ↦ (E w : ℝ) := continuous_subtypeVal.comp hE
  have hEu : ∀ z, E (stoneCechUnit z) = fX z.1 z.2 := stoneCechExtend_stoneCechUnit hb
  let U : Fin 2 → Set (StoneCech (Xset × (ℕ → ℕ))) :=
    ![{w | (E w : ℝ) < 1}, {w | 0 < (E w : ℝ)}]
  have hU : ∀ i, IsOpen (U i) := by
    intro i
    fin_cases i
    exacts [isOpen_lt hEv continuous_const, isOpen_lt continuous_const hEv]
  have hcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun w ↦ mem_iUnion.2 ?_
    rcases lt_or_ge (E w : ℝ) 1 with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, show (0 : ℝ) < E w from zero_lt_one.trans_le h⟩
  obtain ⟨m, V, hV, hVc, hord⟩ := hdim 2 U hU hcov
  have hdisj : ∀ w j l, w ∈ V j → w ∈ V l → j = l := by
    intro w j l hj hl
    exact (ncard_le_one_iff_subsingleton (s := {j | w ∈ V j})).1 (hord w) hj hl
  let W := ⋃ j ∈ {j | V j ⊆ U 0}, V j
  have hW : IsClopen W := by
    have hWo : IsOpen W := isOpen_biUnion fun j _ ↦ (hV j).1
    refine ⟨?_, hWo⟩
    have : Wᶜ = ⋃ j ∈ {j | ¬ V j ⊆ U 0}, V j := by
      ext w
      refine ⟨fun hw ↦ ?_, fun hw hw' ↦ ?_⟩
      · obtain ⟨j, hj⟩ := mem_iUnion.1 (hVc.symm ▸ mem_univ w)
        exact mem_biUnion (x := j) (fun h ↦ hw (mem_biUnion h hj)) hj
      · obtain ⟨j, hj, hwj⟩ := mem_iUnion₂.1 hw
        obtain ⟨l, hl, hwl⟩ := mem_iUnion₂.1 hw'
        exact hj (hdisj w j l hwj hwl ▸ hl)
    rw [← isOpen_compl_iff, this]
    exact isOpen_biUnion fun j _ ↦ (hV j).1
  let h : Xset × (ℕ → ℕ) → Bool := fun z ↦ decide (stoneCechUnit z ∉ W)
  have hh : Continuous h := by
    refine (continuous_discrete_rng (β := Bool)).2 fun c ↦ ?_
    have hcl : IsClopen (stoneCechUnit ⁻¹' W) := hW.preimage continuous_stoneCechUnit
    cases c
    · convert hcl.isOpen using 1
      ext z
      simp [h]
    · convert hcl.compl.isOpen using 1
      ext z
      simp [h]
  refine no_separator h hh (fun x p h0 ↦ ?_) fun x p h1 ↦ ?_
  · refine decide_eq_false (not_not_intro ?_)
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hVc.symm ▸ mem_univ (stoneCechUnit (x, p)))
    obtain ⟨i, hi⟩ := (hV j).2
    refine mem_biUnion (x := j) ?_ hj
    fin_cases i
    · exact hi
    · have h2 : (0 : ℝ) < E (stoneCechUnit (x, p)) := hi hj
      rw [hEu, h0] at h2
      exact absurd h2 (lt_irrefl _)
  · refine decide_eq_true fun hmem ↦ ?_
    obtain ⟨j, hj, hwj⟩ := mem_iUnion₂.1 hmem
    have h2 : (E (stoneCechUnit (x, p)) : ℝ) < 1 := hj hwj
    rw [hEu, h1] at h2
    exact lt_irrefl _ h2

/-- There is a Tychonoff space whose Čech–Stone covering dimension is raised by taking the product
with the irrationals. -/
public theorem proved : ProductWithIrrationalsRaisesDim :=
  ⟨Xset, inferInstance, inferInstance, inferInstance, 0, coveringDimLe_zero,
    not_coveringDimLe_zero⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0487
