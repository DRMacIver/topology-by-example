/-
Copyright (c) 2026 Vadim. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vadim
-/
module

public import TopologyByExample.Theorems.TinyBundle053
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Data.Nat.Pairing
public import TopologyByExample.Cardinals.SpacesCore

/-!
# A subspace of the Stone–Čech remainder with no clopen separator

Rows are free ultrafilters supported on sequences of finite approximations
to a countable set. Their values are prescribed by that set and a column.
We extend this function to its points of local convergence. Each neighbourhood of a chosen
Fubini limit contains a row at the limiting node in some column. We use
this fact to contradict the stable column suprema of any clopen separator.

The mathematical argument and Lean formalisation were developed by ChatGPT
(OpenAI Codex, GPT-6) under the direction of Vadim.
-/

open Set Filter Topology Cardinal TopologyByExample.OpenProblems
noncomputable section
namespace TopologyByExample.RemainderClopenSeparation

/-! ### Countable sets as nodes and simultaneous diagonalisation -/

private abbrev Token := ℕ → ℕ → ℝ
private abbrev Node := {s : Set Token // s.Countable}
private abbrev D := Finset Token × ℕ × ℕ

private def total (s : ℕ → Node) : Node :=
  ⟨⋃ i, (s i).val, countable_iUnion fun i => (s i).property⟩

private theorem below (s : ℕ → Node) (i : ℕ) : s i ≤ total s :=
  subset_iUnion (fun n => (s n).val) i

-- A play can realise any prescribed label, even when an extension is imposed
-- after every move. We only use the union of the moves.
private def Play (L : Node → ℕ → ℝ) : Prop :=
  ∀ (s : Node) (a : ℕ → ℝ) (g : ℕ → Node → Node), (∀ i t, t ≤ g i t) →
    ∃ t : ℕ → Node, s ≤ t 0 ∧ (∀ i, g i (t i) ≤ t (i + 1)) ∧ L (total t) = a

-- Diagonalise against all the purported counterstrategies at once.
private theorem labelling : ∃ L, Play L := by
  classical
  have he (s : Node) : ∃ e : ℕ → Token, ∀ x ∈ s.val, ∃ i, e i = x := by
    by_cases h : s.val.Nonempty
    · obtain ⟨e, he⟩ := s.property.exists_eq_range h
      exact ⟨e, fun x hx => show x ∈ range e from he ▸ hx⟩
    · exact ⟨fun _ => 0, fun x hx => (h ⟨x, hx⟩).elim⟩
  choose e he using he
  by_contra! h
  have bad (n : ℕ) := h (fun s => e s n n)
  unfold Play at bad
  push Not at bad
  choose s a g hg fail using bad
  let init : Node := ⟨insert a (total s).val, (total s).property.insert _⟩
  let t := Nat.rec (motive := fun _ => Node) init fun i u => total (fun n => g n i u)
  obtain ⟨n, hn⟩ := he (total t) a (below t 0 (show a ∈ init.val from mem_insert _ _))
  apply fail n t ((below s n).trans (show total s ≤ init from subset_insert _ _))
    (fun i => below (fun j => g j i (t i)) n)
  exact congrFun hn n

/-! ### Two properties of the Fubini square -/

private def V : Ultrafilter ℕ := Ultrafilter.of atTop
private def U : Ultrafilter ℕ := V.bind fun m => V.map (Nat.pair m)
private def k (i : ℕ) := (Nat.unpair i).1

private theorem tailV : (V : Filter ℕ) ≤ atTop := Ultrafilter.of_le _

private theorem tailU : (U : Filter ℕ) ≤ atTop := by
  change Tendsto (fun i => i) (U : Filter ℕ) atTop
  refine tendsto_atTop.2 fun n => ?_
  change ∀ᶠ m in (V : Filter ℕ), ∀ᶠ j in (V : Filter ℕ), n ≤ Nat.pair m j
  exact ((eventually_ge_atTop n).filter_mono tailV).mono fun m hm =>
    Eventually.of_forall fun j => hm.trans (Nat.left_le_pair m j)

private theorem ktend : Tendsto k (U : Filter ℕ) atTop := by
  refine tendsto_atTop.2 fun n => ?_
  change ∀ᶠ m in (V : Filter ℕ), ∀ᶠ j in (V : Filter ℕ), n ≤ k (Nat.pair m j)
  exact ((eventually_ge_atTop n).filter_mono tailV).mono fun m hm =>
    Eventually.of_forall fun j => by simpa [k] using hm

private theorem repeat_col {p : ℕ → Prop} (h : ∀ᶠ i in (U : Filter ℕ), p i) :
    ∃ m, ∀ n : ℕ, ∃ i ≥ n, p i ∧ k i = m := by
  change ∀ᶠ m in (V : Filter ℕ), ∀ᶠ j in (V : Filter ℕ), p (Nat.pair m j) at h
  obtain ⟨m, hm⟩ := h.exists
  refine ⟨m, fun n => ?_⟩
  obtain ⟨j, hj, hp⟩ := (((eventually_ge_atTop n).filter_mono tailV).and hm).exists
  exact ⟨_, hj.trans (Nat.right_le_pair m j), hp, by simp [k]⟩

/-! ### Rows and finite approximations -/

private structure Row where
  b : Node
  m : ℕ
  seq : ℕ → D
  sub : ∀ n, ↑(seq n).1 ⊆ b.val
  col : ∀ n, (seq n).2.1 = m
  high : ∀ n, n ≤ (seq n).2.2
  hit : ∀ z ∈ b.val, ∀ᶠ n in atTop, z ∈ (seq n).1

private def Row.u (w : Row) := V.map w.seq

private theorem Row.large (w : Row) (N : ℕ) :
    ∀ᶠ d in (w.u : Filter D), N ≤ d.2.2 :=
  ((eventually_ge_atTop N).filter_mono tailV).mono fun n hn => hn.trans (w.high n)

private theorem Row.contains (w : Row) {z : Token} (hz : z ∈ w.b.val) :
    ∀ᶠ d in (w.u : Filter D), z ∈ d.1 :=
  (w.hit z hz).filter_mono tailV

private theorem Row.top (w : Row) :
    ∀ᶠ d in (w.u : Filter D), (d.1 : Set Token) ⊆ w.b.val ∧ d.2.1 = w.m :=
  show ∀ᶠ n in (V : Filter ℕ), ↑(w.seq n).1 ⊆ w.b.val ∧ (w.seq n).2.1 = w.m from
    Eventually.of_forall fun n => ⟨w.sub n, w.col n⟩

private theorem Row.sparse (w : Row) {z : Token} (hz : z ∈ w.b.val) :
    ∃ N, ∀ d ∈ range w.seq, N ≤ d.2.2 → z ∈ d.1 := by
  obtain ⟨n, hn⟩ := eventually_atTop.1 (w.hit z hz)
  obtain ⟨B, hB⟩ := ((finite_lt_nat n).image (fun i => (w.seq i).2.2)).bddAbove
  refine ⟨B+1, ?_⟩
  rintro _ ⟨i, rfl⟩ hi
  exact hn i (le_of_not_gt fun h => (not_lt_of_ge (hB ⟨i, h, rfl⟩)) hi)

private theorem exhaust (b : Node) : ∃ f : ℕ → Finset Token,
    (∀ n, ↑(f n) ⊆ b.val) ∧ ∀ z ∈ b.val, ∀ᶠ n in atTop, z ∈ f n := by
  classical
  by_cases h : b.val.Nonempty
  · obtain ⟨e, he⟩ := b.property.exists_eq_range h
    refine ⟨fun n => (Finset.range n).image e, ?_, ?_⟩
    · intro n z hz
      rw [he]
      exact (Finset.mem_image.mp hz).imp fun i hi => hi.2
    · rw [he]
      rintro _ ⟨i, rfl⟩
      exact (eventually_gt_atTop i).mono fun n hn =>
        Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr hn, rfl⟩
  · exact ⟨fun _ => ∅, by simp, fun z hz => (h ⟨z, hz⟩).elim⟩

private theorem exists_row (b : Node) (m : ℕ) : ∃ w : Row, w.b = b ∧ w.m = m := by
  obtain ⟨f, hf, he⟩ := exhaust b
  exact ⟨⟨b, m, fun n => (f n, m, n), hf, fun _ => rfl, fun _ => le_rfl, he⟩, rfl, rfl⟩

private theorem same (x y : Row) (h : range x.seq ∈ y.u) :
    y.b = x.b ∧ y.m = x.m := by
  have h' : ∀ᶠ d in (y.u : Filter D), d ∈ range x.seq := h
  obtain ⟨d, hd, _, hc⟩ := (h'.and y.top).exists
  obtain ⟨i, rfl⟩ := hd
  refine ⟨Subtype.ext (Subset.antisymm ?_ ?_), hc.symm.trans (x.col i)⟩
  · intro z hz
    obtain ⟨d, hd, hz'⟩ := (h'.and (y.contains hz)).exists
    obtain ⟨n, rfl⟩ := hd
    exact x.sub n hz'
  · intro z hz
    obtain ⟨N, hN⟩ := x.sparse hz
    obtain ⟨d, hd, hn, hs, _⟩ := (h'.and ((y.large N).and y.top)).exists
    exact hs (hN d hd hn)

/-! ### Control of a union of supports and the single-column contact lemma -/

private structure Chain (b : Node) (x : ℕ → Row) : Prop where
  sub : ∀ i, (x i).b ≤ b
  col : ∀ i, (x i).m = k i
  hit : ∀ z ∈ b.val, ∀ᶠ i in atTop, z ∈ (x i).b.val

private structure Blocks (b : Node) (x : ℕ → Row) where
  E : ℕ → Set D
  big : ∀ i, E i ∈ (x i).u
  small : ∀ i, E i ⊆ range (x i).seq
  hit : ∀ z ∈ b.val, ∀ᶠ i in atTop, ∀ d ∈ E i, z ∈ d.1

private theorem blocks {b : Node} {x : ℕ → Row} (h : Chain b x) :
    Nonempty (Blocks b x) := by
  classical
  obtain ⟨f, -, hf⟩ := exhaust b
  let A (i : ℕ) := (f i).filter (· ∈ (x i).b.val)
  refine ⟨⟨fun i => {d | d ∈ range (x i).seq ∧ ∀ z ∈ A i, z ∈ d.1},
    fun i => Eventually.and (p := fun d => d ∈ range (x i).seq)
      (q := fun d => ∀ z ∈ A i, z ∈ d.1) ?_ ?_, fun _ _ hd => hd.1, ?_⟩⟩
  · exact Ultrafilter.mem_map.mpr (univ_mem' fun n => mem_range_self n)
  · exact (eventually_all_finset (A i)).mpr fun z hz =>
      (x i).contains (Finset.mem_filter.mp hz).2
  · intro z hz
    exact ((hf z hz).and (h.hit z hz)).mono fun i hi d hd =>
      hd.2 z (Finset.mem_filter.mpr hi)

private theorem Blocks.props {b : Node} {x : ℕ → Row} (F : Blocks b x)
    (h : Chain b x) {i : ℕ} {d : D} (hd : d ∈ F.E i) :
    (d.1 : Set Token) ⊆ b.val ∧ d.2.1 = k i := by
  obtain ⟨n, rfl⟩ := F.small i hd
  exact ⟨fun _ hz => h.sub i ((x i).sub n hz), ((x i).col n).trans (h.col i)⟩

-- An ultrafilter containing the union need not contain one of the blocks.
-- If it avoids them all, each element of the limiting node is forced in its row.
private theorem Blocks.cases {b : Node} {x : ℕ → Row} (F : Blocks b x)
    (h : Chain b x) (I : Set ℕ) (y : Row)
    (hy : {d | ∃ i ∈ I, d ∈ F.E i} ∈ y.u) :
    ∃ i ∈ I, y.m = k i ∧ (y.b = (x i).b ∨ y.b = b) := by
  have hy' : ∀ᶠ d in (y.u : Filter D), ∃ i ∈ I, d ∈ F.E i := hy
  by_cases H : ∃ i ∈ I, F.E i ∈ y.u
  · obtain ⟨i, hi, he⟩ := H
    have hs := same (x i) y (mem_of_superset he (F.small i))
    exact ⟨i, hi, hs.2.trans (h.col i), Or.inl hs.1⟩
  obtain ⟨d, ⟨i, hi, hd⟩, _, hc⟩ := (hy'.and y.top).exists
  refine ⟨i, hi, hc.symm.trans (F.props h hd).2, Or.inr (Subtype.ext (Subset.antisymm ?_ ?_))⟩
  · intro z hz
    obtain ⟨e, ⟨j, _, he⟩, hze⟩ := (hy'.and (y.contains hz)).exists
    exact (F.props h he).1 hze
  · intro z hz
    obtain ⟨N, hN⟩ := eventually_atTop.mp (F.hit z hz)
    have hv : ∀ᶠ e in (y.u : Filter D), ∀ j ∈ I ∩ Iio N, e ∉ F.E j :=
      (eventually_all_finite ((finite_lt_nat N).subset inter_subset_right)).mpr fun j hj =>
        Ultrafilter.compl_mem_iff_notMem.mpr fun hm => H ⟨j, hj.1, hm⟩
    obtain ⟨e, ⟨j, hj, he⟩, hn, hs, _⟩ := (hy'.and (hv.and y.top)).exists
    exact hs (hN j (le_of_not_gt fun hlt => hn j ⟨hj, hlt⟩ he) e he)

private def point (x : ℕ → Row) : Ultrafilter D := U.bind fun i => (x i).u

-- Sample one triple from each of infinitely many blocks in a fixed column.
-- The sampled sequence is itself a row with node b.
private theorem Blocks.contact {b : Node} {x : ℕ → Row} (F : Blocks b x)
    (h : Chain b x) {H : Set D} (hH : H ∈ point x) :
    ∃ y : Row, y.b = b ∧ H ∈ y.u := by
  obtain ⟨m, hm⟩ := repeat_col (p := fun i => H ∈ (x i).u) hH
  choose i hi hmem hk using hm
  have pick (n : ℕ) : ∃ d ∈ F.E (i n), d ∈ H ∧ n ≤ d.2.2 :=
    ((x (i n)).u.nonempty_of_mem
      (inter_mem (F.big _) (inter_mem (hmem n) ((x (i n)).large n))))
  choose d hd hH' hn using pick
  refine ⟨⟨b, m, d, fun n => (F.props h (hd n)).1,
    fun n => (F.props h (hd n)).2.trans (hk n), hn, ?_⟩, rfl,
    Ultrafilter.mem_map.mpr (univ_mem' hH')⟩
  intro z hz
  obtain ⟨N, hN⟩ := eventually_atTop.mp (F.hit z hz)
  exact (eventually_ge_atTop N).mono fun n hn' => hN _ (hn'.trans (hi n)) _ (hd n)

/-! ### Coding countable membership tests by clopens of the remainder -/

open TopologyByExample.Cardinals

private abbrev Tests := {s : Set D // s.Countable}

private theorem tests_small : Nonempty (Tests ↪ Set ℕ) := by
  classical
  have : Infinite Token := Infinite.of_injective (fun x : ℝ => fun _ _ : ℕ => x)
    fun x y h => congrFun (congrFun h 0) 0
  have hd : #D ≤ 𝔠 := by
    simp only [D, mk_prod, lift_id, mk_finset_of_infinite, Token, mk_arrow, mk_real,
      mk_nat, continuum_power_aleph0]
    exact (mul_le_mul' le_rfl ((mul_le_mul' aleph0_le_continuum aleph0_le_continuum).trans_eq
      continuum_mul_self)).trans_eq continuum_mul_self
  change #Tests ≤ #(Set ℕ)
  rw [mk_set, mk_nat, two_power_aleph0]
  trans #{s : Set D // #s ≤ ℵ₀}
  · exact mk_subtype_le_of_subset fun _ hs => mk_le_aleph0_iff.mpr hs.to_subtype
  exact (mk_bounded_set_le D ℵ₀).trans ((power_le_power_right
    (max_le hd aleph0_le_continuum)).trans_eq continuum_power_aleph0)

private structure Coding where
  e : D → Ultrafilter ℕ
  free : ∀ d, (e d : Filter ℕ) ≤ atTop
  test : ∀ A : Set D, A.Countable → ∃ B : Set ℕ, ∀ d, B ∈ e d ↔ d ∈ A

private theorem coding : Nonempty Coding := by
  classical
  obtain ⟨c⟩ := tests_small
  obtain ⟨r⟩ : Nonempty (IndepCarrier ℕ ≃ ℕ) := Cardinal.eq.mp mk_indepCarrier
  let J := Finset Tests × ℕ
  let B (t : Tests) := r.symm ⁻¹' indepSet (c t)
  have aux (d : D) (j : J) : ∃ n ≥ j.2, ∀ t ∈ j.1, n ∈ B t ↔ d ∈ t.val := by
    let P := (j.1.filter fun t => d ∈ t.val).image c
    let N := (j.1.filter fun t => d ∉ t.val).image c
    have hd : Disjoint P N := by
      rw [Finset.disjoint_left]
      intro s hs ht
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hs
      obtain ⟨b, hb, he⟩ := Finset.mem_image.mp ht
      obtain rfl := c.injective he
      exact (Finset.mem_filter.mp hb).2 (Finset.mem_filter.mp ha).2
    have hi := (indepSet_bool_comb_infinite P N hd).image r.injective.injOn
    obtain ⟨n, ⟨p, ⟨hp, hn⟩, rfl⟩, hgt⟩ := hi.exists_gt j.2
    refine ⟨_, hgt.le, fun t ht => ?_⟩
    change r.symm (r p) ∈ indepSet (c t) ↔ _
    rw [r.symm_apply_apply]
    exact ⟨fun hm => by
      by_contra ha
      exact (mem_iInter₂.mp hn (c t)
        (Finset.mem_image.mpr ⟨t, Finset.mem_filter.mpr ⟨ht, ha⟩, rfl⟩)) hm,
      fun ha => mem_iInter₂.mp hp (c t)
        (Finset.mem_image.mpr ⟨t, Finset.mem_filter.mpr ⟨ht, ha⟩, rfl⟩)⟩
  choose g hg htest using aux
  let l : Ultrafilter J := Ultrafilter.of atTop
  have hl : (l : Filter J) ≤ atTop := Ultrafilter.of_le _
  refine ⟨⟨fun d => l.map (g d), ?_, ?_⟩⟩
  · intro d
    change Tendsto (g d) (l : Filter J) atTop
    exact tendsto_atTop.2 fun n => ((eventually_ge_atTop ((∅, n) : J)).filter_mono hl).mono
      fun j hj => hj.2.trans (hg d j)
  · intro A hA
    let t : Tests := ⟨A, hA⟩
    refine ⟨B t, fun d => ?_⟩
    have ht : ∀ᶠ j in (l : Filter J), g d j ∈ B t ↔ d ∈ A :=
      ((eventually_ge_atTop (({t}, 0) : J)).filter_mono hl).mono fun j hj =>
        htest d j t (hj.1 (Finset.mem_singleton_self _))
    change (∀ᶠ j in (l : Filter J), g d j ∈ B t) ↔ _
    exact ⟨fun h => ((ht.and h).mono fun _ hj => hj.1.mp hj.2).exists.choose_spec,
      fun h => ht.mono fun _ hj => hj.mpr h⟩

private def Coding.embed (c : Coding) (p : Ultrafilter D) : BetaNatRemainder :=
  ⟨p.bind c.e, by
    change (p.bind c.e : Filter ℕ) ≤ cofinite
    rw [Nat.cofinite_eq_atTop]
    intro s hs
    change ∀ᶠ d in (p : Filter D), s ∈ c.e d
    exact Eventually.of_forall fun d => c.free d hs⟩

private theorem Coding.realize (c : Coding) {A : Set D} (ha : A.Countable) :
    ∃ B : Set ℕ, ∀ u : Ultrafilter D, B ∈ (c.embed u).val ↔ A ∈ u := by
  obtain ⟨B, hB⟩ := c.test A ha
  have eq : {d | B ∈ c.e d} = A := Set.ext hB
  refine ⟨B, fun u => ?_⟩
  change {d | B ∈ c.e d} ∈ u ↔ _
  rw [eq]

-- Extend the row function to every point having a unique local limit.
private structure Good (e : Row → BetaNatRemainder) (f : Row → ℝ)
    (p : BetaNatRemainder) (r : ℝ) : Prop where
  near : ∀ B ∈ p.val, ∃ w, B ∈ (e w).val
  approx : ∀ ε : ℝ, 0 < ε → ∃ B ∈ p.val, ∀ w, B ∈ (e w).val → dist (f w) r < ε

private theorem Good.bound {e : Row → BetaNatRemainder} {f : Row → ℝ}
    {p : BetaNatRemainder} {r : ℝ} (hp : Good e f p r)
    {B : Set ℕ} (hb : B ∈ p.val) {s ε : ℝ}
    (h : ∀ w, B ∈ (e w).val → dist (f w) s < ε) : dist r s ≤ ε := by
  by_contra! hlt
  obtain ⟨A, ha, hA⟩ := hp.approx _ (sub_pos.mpr hlt)
  obtain ⟨w, hw⟩ := hp.near _ (inter_mem ha hb)
  obtain ⟨h1, h2⟩ := inter_mem_iff.mp hw
  have hs := h w h2
  have hr := hA w h1
  rw [dist_comm] at hr
  linarith [dist_triangle r (f w) s]

private theorem local_basic {S : Set BetaNatRemainder} {C : Set S}
    (hC : IsOpen C) (x : S) (hx : x ∈ C) :
    ∃ B ∈ x.val.val, ∀ y : S, B ∈ y.val.val → y ∈ C := by
  obtain ⟨A, hA, rfl⟩ := isOpen_induced_iff.mp hC
  obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.mp hA
  obtain ⟨_, ⟨B, rfl⟩, hb, hs⟩ :=
    ultrafilterBasis_is_basis.exists_subset_of_mem_open (show x.val.val ∈ G from hx) hG
  exact ⟨B, hb, fun y hy => hs hy⟩

private def Separates (S : Set BetaNatRemainder) (f : S → ℝ) : Prop :=
  ∃ C : Set S, IsClopen C ∧ (∀ x, f x = 0 → x ∈ C) ∧ ∀ x ∈ C, f x < 1

-- A clopen separator pulls back to a set of rows that contains a full
-- neighbourhood of each of its accumulation points in the extension.
private theorem abstract_cut
    (h : ∀ (S : Set BetaNatRemainder) (f : S → ℝ), Continuous f → Separates S f)
    (e : Row → BetaNatRemainder) (f : Row → ℝ) (hrow : ∀ w, Good e f (e w) (f w)) :
    ∃ C : Set Row, (∀ w, f w = 0 → w ∈ C) ∧ (∀ w ∈ C, f w < 1) ∧
      ∀ p r, Good e f p r → (∀ B ∈ p.val, ∃ w ∈ C, B ∈ (e w).val) →
        ∃ B ∈ p.val, ∀ w, B ∈ (e w).val → w ∈ C := by
  classical
  let S : Set BetaNatRemainder := {p | ∃ r, Good e f p r}
  have hex (p : S) : ∃ r, Good e f p.val r := p.property
  choose F hF using hex
  let w' (w : Row) : S := ⟨e w, f w, hrow w⟩
  have heq (w : Row) : F (w' w) = f w := by
    by_contra hn
    have hp := dist_pos.mpr hn
    obtain ⟨B, hB, hb⟩ := (hF (w' w)).approx _ hp
    exact (lt_irrefl _) ((dist_comm _ _).trans_lt (hb w hB))
  have hc : Continuous F := by
    apply continuous_iff_continuousAt.mpr
    intro p
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    obtain ⟨B, hB, hb⟩ := (hF p).approx _ (half_pos hε)
    have ho : IsOpen {q : S | B ∈ q.val.val} :=
      (ultrafilter_isOpen_basic B).preimage
        (continuous_subtypeVal.comp continuous_subtypeVal)
    exact (ho.eventually_mem (show p ∈ {q : S | B ∈ q.val.val} from hB)).mono
      fun q hq => lt_of_le_of_lt ((hF q).bound (B := B) hq hb) (half_lt_self hε)
  obtain ⟨C, hC, hz, hl⟩ := h S F hc
  refine ⟨w' ⁻¹' C, fun w hw => hz _ ((heq w).trans hw), fun w hw => ?_, ?_⟩
  · rw [← heq w]
    exact hl _ hw
  intro p r hp ha
  let q : S := ⟨p, r, hp⟩
  have hq : q ∈ C := by
    by_contra hq
    obtain ⟨B, hB, hb⟩ := local_basic hC.compl.isOpen q hq
    obtain ⟨w, hw, hw'⟩ := ha B hB
    exact hb (w' w) hw' hw
  obtain ⟨B, hB, hb⟩ := local_basic hC.isOpen q hq
  exact ⟨B, hB, fun w => hb (w' w)⟩

/-! ### Local convergence at rows and at Fubini limits -/

private abbrev Label := Node → ℕ → ℝ
private def rowMap (c : Coding) (w : Row) := c.embed w.u
private def score (L : Label) (w : Row) : ℝ := L w.b w.m

private theorem row_good (c : Coding) (L : Label) (w : Row) :
    Good (rowMap c) (score L) (rowMap c w) (score L w) := by
  refine ⟨fun _ h => ⟨w, h⟩, fun ε hε => ?_⟩
  obtain ⟨B, hB⟩ := c.realize (countable_range w.seq)
  refine ⟨B, (hB _).mpr (Ultrafilter.mem_map.mpr (univ_mem' fun n => mem_range_self n)),
    fun y hy => ?_⟩
  obtain ⟨hb, hm⟩ := same w y ((hB _).mp hy)
  simpa [score, hb, hm] using hε

private theorem limit_good (c : Coding) (L : Label) (b : Node) (x : ℕ → Row)
    (h : Chain b x) (F : Blocks b x) (r : ℝ)
    (hx : Tendsto (fun i => score L (x i)) (U : Filter ℕ) (𝓝 r))
    (ha : Tendsto (fun i => L b (k i)) (U : Filter ℕ) (𝓝 r)) :
    Good (rowMap c) (score L) (c.embed (point x)) r := by
  constructor
  · intro B hB
    change ∀ᶠ i in (U : Filter ℕ), B ∈ (rowMap c (x i)).val at hB
    obtain ⟨i, hi⟩ := hB.exists
    exact ⟨_, hi⟩
  intro ε hε
  let I := {i | dist (score L (x i)) r < ε ∧ dist (L b (k i)) r < ε}
  have hI : I ∈ U := (Metric.tendsto_nhds.mp hx ε hε).and (Metric.tendsto_nhds.mp ha ε hε)
  let A := {d | ∃ i ∈ I, d ∈ F.E i}
  have hc : A.Countable := by
    refine (countable_iUnion fun i => countable_range (x i).seq).mono ?_
    rintro d ⟨i, -, hi⟩
    exact mem_iUnion.mpr ⟨i, F.small i hi⟩
  obtain ⟨B, hB⟩ := c.realize hc
  refine ⟨B, (hB _).mpr ?_, fun y hy => ?_⟩
  · change {i | A ∈ (x i).u} ∈ U
    exact mem_of_superset hI fun i hi =>
      mem_of_superset (F.big i) fun d hd => ⟨i, hi, hd⟩
  · obtain ⟨i, hi, hm, hb⟩ := F.cases h I y ((hB _).mp hy)
    rcases hb with he | he
    · simpa only [score, he, hm, h.col] using hi.1
    · simpa only [score, he, hm] using hi.2

/-! ### Stabilising the suprema and choosing the forbidden labels -/

-- Address the countably many rational thresholds, lowering the supremum
-- past the current threshold whenever an extension can do so.
private theorem stabilize (R : ℕ → Node → ℝ) (hr : ∀ m, Antitone (R m)) :
    ∃ s : Node, ∀ m t, s ≤ t → R m t = R m s := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℚ)
  have step (i : ℕ) (s : Node) : ∃ t : Node, s ≤ t ∧
      ((∃ u, s ≤ u ∧ R (e i).1 u < ((e i).2 : ℝ)) → R (e i).1 t < ((e i).2 : ℝ)) := by
    by_cases h : ∃ u, s ≤ u ∧ R (e i).1 u < ((e i).2 : ℝ)
    · obtain ⟨t, ht, hl⟩ := h
      exact ⟨t, ht, fun _ => hl⟩
    exact ⟨s, le_rfl, fun ht => (h ht).elim⟩
  choose g hg hg' using step
  let t := Nat.rec (motive := fun _ => Node) ⟨∅, countable_empty⟩ g
  refine ⟨total t, fun m s hs => le_antisymm (hr m hs) (le_of_not_gt ?_)⟩
  intro h
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn h
  obtain ⟨i, hi⟩ := he (m, q)
  have hstep := hg' i (t i)
  rw [hi] at hstep
  exact (not_lt_of_ge (hr m (below t (i+1)))) ((hstep ⟨s, (below t i).trans hs, hq⟩).trans hq')

-- The positive excess vanishes along U, but prevents membership in the
-- proposed separator at every individual column.
private def gap (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem gap_pos (n : ℕ) : 0 < gap n := by
  unfold gap
  positivity

private theorem diagonal (L : Label) (hL : Play L) (C : Set Row)
    (hz : ∀ w, score L w = 0 → w ∈ C) (hone : ∀ w ∈ C, score L w < 1) :
    ∃ (b : Node) (x : ℕ → Row) (r : ℝ), Chain b x ∧ (∀ i, x i ∈ C) ∧
      Tendsto (fun i => score L (x i)) (U : Filter ℕ) (𝓝 r) ∧
      Tendsto (fun i => L b (k i)) (U : Filter ℕ) (𝓝 r) ∧
      ∀ w : Row, w.b = b → w ∉ C := by
  classical
  let values (m : ℕ) (s : Node) :=
    {v : ℝ | ∃ w ∈ C, s ≤ w.b ∧ w.m = m ∧ score L w = v}
  have zero (m : ℕ) (s : Node) : (0 : ℝ) ∈ values m s := by
    obtain ⟨t, ht, -, hzero⟩ := hL s 0 (fun _ u => u) (fun _ _ => le_rfl)
    obtain ⟨w, hw, hm⟩ := exists_row (total t) m
    have hw0 : score L w = 0 := by rw [score, hw, hzero]; rfl
    exact ⟨w, hz w hw0, hw.symm ▸ ht.trans (below t 0), hm, hw0⟩
  have bd (m s) : (1 : ℝ) ∈ upperBounds (values m s) := by
    rintro _ ⟨w, hw, -, -, rfl⟩
    exact (hone w hw).le
  let R (m : ℕ) (s : Node) := sSup (values m s)
  have anti (m) : Antitone (R m) := by
    intro s t hst
    apply csSup_le ⟨0, zero m t⟩
    rintro _ ⟨w, hw, ht, hm, rfl⟩
    exact le_csSup ⟨1, bd m s⟩ ⟨w, hw, hst.trans ht, hm, rfl⟩
  obtain ⟨s, hs⟩ := stabilize R anti
  let a (m : ℕ) := R m s + gap m
  have step (i : ℕ) (t : Node) : ∃ w ∈ C, t ≤ w.b ∧ w.m = k i ∧
      R (k i) t - gap (k i) < score L w ∧ score L w ≤ R (k i) t := by
    obtain ⟨v, hv, hl⟩ := exists_lt_of_lt_csSup ⟨0, zero (k i) t⟩
      (sub_lt_self (R (k i) t) (gap_pos (k i)))
    have hu := le_csSup ⟨1, bd (k i) t⟩ hv
    obtain ⟨w, hw, ht, hm, rfl⟩ := hv
    exact ⟨w, hw, ht, hm, hl, hu⟩
  choose W hC hw hm hlo hhi using step
  obtain ⟨t, ht, htu, ha⟩ := hL s a (fun i u => (W i u).b) hw
  let x := fun i => W i (t i)
  have mono : Monotone t := monotone_nat_of_le_succ fun i => (hw i _).trans (htu i)
  have hchain : Chain (total t) x := by
    refine ⟨fun i => (htu i).trans (below t _), fun i => hm i _, ?_⟩
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact (eventually_ge_atTop i).mono fun j hj => (hw j (t j)) (mono hj hi)
  let v (i : ℕ) := R (k i) s
  have hv : Icc (0 : ℝ) 1 ∈ U.map v := by
    refine Ultrafilter.mem_map.mpr (univ_mem' fun i => ?_)
    exact ⟨le_csSup ⟨1, bd _ _⟩ (zero _ _), csSup_le ⟨0, zero _ _⟩ (bd _ _)⟩
  obtain ⟨r, -, hr⟩ := isCompact_Icc.ultrafilter_le_nhds (U.map v) (le_principal_iff.mpr hv)
  have hvr : Tendsto v (U : Filter ℕ) (𝓝 r) := hr
  have htend : Tendsto (fun i => gap (k i)) (U : Filter ℕ) (𝓝 0) :=
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp ktend
  refine ⟨total t, x, r, hchain, fun i => hC i _, ?_, ?_, ?_⟩
  · refine tendsto_of_tendsto_of_tendsto_of_le_of_le
      (show Tendsto (fun i => v i - gap (k i)) _ (𝓝 r) by
        simpa only [sub_zero] using hvr.sub htend) hvr ?_ ?_
    · intro i
      have h := (hlo i (t i)).le
      rw [hs (k i) (t i) (ht.trans (mono (Nat.zero_le i)))] at h
      exact h
    · intro i
      exact (hhi i (t i)).trans_eq (hs _ _ (ht.trans (mono (Nat.zero_le i))))
  · rw [ha]
    simpa only [add_zero] using hvr.add htend
  · intro w he hc
    have hu : score L w ≤ R w.m s :=
      le_csSup ⟨1, bd _ _⟩ ⟨w, hc, he.symm ▸ ht.trans (below t 0), rfl, rfl⟩
    rw [score, he, ha] at hu
    exact (not_lt_of_ge hu) (lt_add_of_pos_right _ (gap_pos _))

/-- On a subspace of the free ultrafilters on the naturals, there is a continuous
real function whose zero set and superlevel set at one have no clopen separator. -/
public theorem counterexample :
    ∃ (S : Set BetaNatRemainder) (f : S → ℝ), Continuous f ∧
      ¬ ∃ C : Set S, IsClopen C ∧ (∀ x, f x = 0 → x ∈ C) ∧ ∀ x ∈ C, f x < 1 := by
  classical
  by_contra hno
  have h (S : Set BetaNatRemainder) (f : S → ℝ) (hf : Continuous f) : Separates S f :=
    Classical.byContradiction fun hn => hno ⟨S, f, hf, hn⟩
  obtain ⟨c⟩ := coding
  obtain ⟨L, hL⟩ := labelling
  obtain ⟨C, hz, hone, hcut⟩ := abstract_cut h (rowMap c) (score L) (row_good c L)
  obtain ⟨b, x, r, hx, hC, ht, ha, hout⟩ := diagonal L hL C hz hone
  obtain ⟨F⟩ := blocks hx
  have hp := limit_good c L b x hx F r ht ha
  have near (B : Set ℕ) (hB : B ∈ (c.embed (point x)).val) :
      ∃ w ∈ C, B ∈ (rowMap c w).val := by
    change ∀ᶠ i in (U : Filter ℕ), B ∈ (rowMap c (x i)).val at hB
    obtain ⟨i, hi⟩ := hB.exists
    exact ⟨x i, hC i, hi⟩
  obtain ⟨B, hB, hsub⟩ := hcut _ _ hp near
  obtain ⟨y, hy, hm⟩ := F.contact hx (H := {d | B ∈ c.e d}) hB
  exact hout y hy (hsub y hm)

end TopologyByExample.RemainderClopenSeparation
end
