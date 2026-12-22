/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import TopologyByExample.Axioms.TowerNumber
import Mathlib.Data.Nat.Nth
import TopologyByExample.Theorems.PseudoIntersection

/-!
# A separable sequentially compact compactum with at least `2 ^ 𝔱` points

A binary tree of infinite sets of naturals has height `𝔱`: at each node the set is divided into two
infinite halves, and at each level below `𝔱` a pseudo-intersection of the sets chosen earlier is
taken. The naturals are mapped to the Cantor cube indexed by the nodes, each `n` to the
characteristic function of the set of nodes containing `n`. The closure of the image is a
separable compact Hausdorff space with at least `2 ^ 𝔱` points, one for each branch.

This closure is sequentially compact. For a sequence of points and a node, consider the set of
indices at which the coordinate of the node is true. If every infinite set of indices were divided
into two infinite parts by one of these sets, then repeated division would give a strictly
increasing sequence of nodes. A diagonal set of indices avoiding the two least nodes above all of
these is not divided by any node.

Consequently, if every separable sequentially compact compact Hausdorff space has at most `𝔠`
points then `2 ^ 𝔱 = 𝔠`. This excludes `𝔱 = 𝔠`, in particular the continuum hypothesis, and
`𝔠 < 2 ^ ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

namespace TowerTree

/-- The levels of the tree. -/
private abbrev Level : Type := towerLength.ToType

/-- The binary tree. The set at level `a` along `f` depends on the values of `f` up to and
including `a`; these sets almost decrease along `f`, and two functions that first differ at `a`
give disjoint sets there. -/
private theorem exists_tree : ∃ C : Level → (Level → Bool) → Set ℕ,
    (∀ a f, (C a f).Infinite) ∧
    (∀ a f g, (∀ c ≤ a, f c = g c) → C a f = C a g) ∧
    (∀ a b f, b ≤ a → C a f ⊆* C b f) ∧
    ∀ a f g, (∀ c < a, f c = g c) → f a ≠ g a → Disjoint (C a f) (C a g) := by
  classical
  have hsplit (B : Set ℕ) : ∃ S : Set ℕ, B.Infinite → (B ∩ S).Infinite ∧ (B \ S).Infinite := by
    by_cases hB : B.Infinite
    · obtain ⟨S, hSB, hS, hS'⟩ := exists_infinite_subset_infinite_sdiff hB
      exact ⟨S, fun _ ↦ ⟨hS.mono fun n hn ↦ ⟨hSB hn, hn⟩, hS'⟩⟩
    · exact ⟨∅, fun h ↦ (hB h).elim⟩
  choose S hS using hsplit
  let half (b : Bool) (B : Set ℕ) : Set ℕ := if b then B ∩ S B else B \ S B
  have half_inf (b : Bool) {B : Set ℕ} (hB : B.Infinite) : (half b B).Infinite := by
    cases b
    · exact (hS B hB).2
    · exact (hS B hB).1
  have half_sub (b : Bool) (B : Set ℕ) : half b B ⊆ B := by
    cases b
    · exact sdiff_subset
    · exact inter_subset_left
  have half_disj {b c : Bool} (hbc : b ≠ c) (B : Set ℕ) : Disjoint (half b B) (half c B) := by
    cases b <;> cases c
    · exact (hbc rfl).elim
    · exact disjoint_left.mpr fun n hn hn' ↦ hn.2 hn'.2
    · exact disjoint_left.mpr fun n hn hn' ↦ hn'.2 hn.2
    · exact (hbc rfl).elim
  let pick (a : Level) (T : Iio a → Set ℕ) : Set ℕ :=
    if h : ∃ Y : Set ℕ, Y.Infinite ∧ ∀ b, Y ⊆* T b then h.choose else ∅
  -- `B a f` is a pseudo-intersection of the halves chosen by `f` below `a`.
  let B : Level → (Level → Bool) → Set ℕ := wellFounded_lt.fix fun a rec f ↦
    pick a fun b ↦ half (f b) (rec b b.property f)
  have hB (a : Level) (f : Level → Bool) : B a f = pick a fun b ↦ half (f b) (B b f) := by
    dsimp only [B]
    rw [WellFounded.fix_eq]
  have hdep (a : Level) : ∀ f g : Level → Bool, (∀ c < a, f c = g c) → B a f = B a g := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro f g hfg
      rw [hB, hB]
      congr 1
      funext b
      rw [hfg b b.property, ih b b.property f g fun c hc ↦ hfg c (hc.trans b.property)]
  have hmain (a : Level) (f : Level → Bool) :
      (B a f).Infinite ∧ ∀ b < a, B a f ⊆* half (f b) (B b f) := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      have hle (b c : Iio a) (hbc : b ≤ c) : half (f c) (B c f) ⊆* half (f b) (B b f) := by
        rcases hbc.eq_or_lt with rfl | hlt
        · exact AlmostSubset.rfl
        · exact AlmostSubset.subset_trans (half_sub _ _) ((ih c c.property).2 b hlt)
      have hex := exists_pseudoIntersection_Iio a (T := fun b ↦ half (f b) (B b f))
        (fun b ↦ half_inf _ (ih b b.property).1) hle fun b c hbc ↦ ?_
      · rw [hB]
        simp only [pick, hex, ↓reduceDIte]
        exact ⟨hex.choose_spec.1, fun b hb ↦ hex.choose_spec.2 ⟨b, hb⟩⟩
      · -- The other half at `c` is almost contained in the set at `b`.
        have hother : half (!f c) (B c f) ⊆* half (f b) (B b f) :=
          AlmostSubset.subset_trans (half_sub _ _) ((ih c c.property).2 b hbc)
        have hi : (half (!f c) (B c f)).Infinite := half_inf _ (ih c c.property).1
        have hd := half_disj (show (!f c) ≠ f c by simp) (B c f)
        refine (hi.sdiff hother).mono ?_
        rintro n ⟨hn, hn'⟩
        exact ⟨by_contra fun hnb ↦ hn' ⟨hn, hnb⟩, disjoint_left.mp hd hn⟩
  refine ⟨fun a f ↦ half (f a) (B a f), fun a f ↦ half_inf _ (hmain a f).1, fun a f g h ↦ ?_,
    fun a b f hba ↦ ?_, fun a f g h hne ↦ ?_⟩
  · dsimp only
    rw [h a le_rfl, hdep a f g fun c hc ↦ h c hc.le]
  · rcases hba.eq_or_lt with rfl | hlt
    · exact AlmostSubset.rfl
    · exact AlmostSubset.subset_trans (half_sub _ _) ((hmain a f).2 b hlt)
  · dsimp only
    rw [hdep a f g h]
    exact half_disj hne _

/-- The order on nodes: `s` lies on or below `r` if the branches agree up to the level of `s`. -/
private def Below (s r : Level × (Level → Bool)) : Prop :=
  s.1 ≤ r.1 ∧ ∀ c ≤ s.1, s.2 c = r.2 c

/-- Two nodes which are not comparable branch at some level. -/
private theorem exists_branching {s r : Level × (Level → Bool)} (h : ¬Below s r)
    (h' : ¬Below r s) :
    ∃ c, c ≤ s.1 ∧ c ≤ r.1 ∧ s.2 c ≠ r.2 c ∧ ∀ d < c, s.2 d = r.2 d := by
  have hne : {c | c ≤ s.1 ∧ c ≤ r.1 ∧ s.2 c ≠ r.2 c}.Nonempty := by
    rcases le_total s.1 r.1 with hle | hle
    · simp only [Below, hle, true_and, not_forall] at h
      obtain ⟨c, hc, hne⟩ := h
      exact ⟨c, hc, hc.trans hle, hne⟩
    · simp only [Below, hle, true_and, not_forall] at h'
      obtain ⟨c, hc, hne⟩ := h'
      exact ⟨c, hc.trans hle, hc, fun he ↦ hne he.symm⟩
  obtain ⟨c, ⟨hs, hr, hc⟩, hmin⟩ := wellFounded_lt.has_min _ hne
  refine ⟨c, hs, hr, hc, fun d hd ↦ ?_⟩
  by_contra hdne
  exact hmin d ⟨hd.le.trans hs, hd.le.trans hr, hdne⟩ hd

/-- If sets `E s` indexed by the nodes almost decrease along branches and are almost disjoint at
incomparable nodes, then some infinite set is not divided by any of them. -/
private theorem exists_undivided {E : Level × (Level → Bool) → Set ℕ}
    (hmono : ∀ s r, Below s r → E r ⊆* E s)
    (hdisj : ∀ s r, ¬Below s r → ¬Below r s → (E s ∩ E r).Finite) :
    ∃ D : Set ℕ, D.Infinite ∧ ∀ s, D ⊆* E s ∨ (D ∩ E s).Finite := by
  classical
  by_contra! hno
  have hchoice (D : Set ℕ) :
      ∃ s, D.Infinite → (D \ E s).Infinite ∧ (D ∩ E s).Infinite := by
    by_cases hD : D.Infinite
    · obtain ⟨s, hs⟩ := hno D hD
      exact ⟨s, fun _ ↦ hs⟩
    · exact ⟨((exists_forall_lt_of_countable_towerLength countable_empty).choose, fun _ ↦ false),
        fun h ↦ (hD h).elim⟩
  choose σ hσ using hchoice
  let D : ℕ → Set ℕ := fun n ↦ Nat.rec univ (fun _ D ↦ D ∩ E (σ D)) n
  have hDs (n : ℕ) : D (n + 1) = D n ∩ E (σ (D n)) := rfl
  let t (n : ℕ) := σ (D n)
  have hDinf (n : ℕ) : (D n).Infinite := by
    induction n with
    | zero => exact infinite_univ
    | succ n ih => exact (hσ _ ih).2
  have hanti : Antitone D := antitone_nat_of_succ_le fun n ↦ inter_subset_left
  have hsub {m n : ℕ} (h : m < n) : D n ⊆ E (t m) :=
    (hanti (Nat.succ_le_of_lt h)).trans inter_subset_right
  -- The nodes form a strictly increasing sequence.
  have hnot {m n : ℕ} (h : m < n) : ¬Below (t n) (t m) := fun hb ↦
    (hσ _ (hDinf n)).1 ((hmono _ _ hb).subset (sdiff_subset_sdiff_left (hsub h)))
  have hinc {m n : ℕ} (h : m < n) : Below (t m) (t n) := by
    by_contra hb
    exact (hσ _ (hDinf n)).2 ((hdisj _ _ hb (hnot h)).subset (inter_subset_inter_left _ (hsub h)))
  -- `δ` is the least level above all of them, and `F` their common extension.
  obtain ⟨δ, hδ, hmin⟩ := wellFounded_lt.has_min {d : Level | ∀ n, (t n).1 < d} <| by
    obtain ⟨d, hd⟩ := exists_forall_lt_of_countable_towerLength
      (countable_range fun n ↦ (t n).1)
    exact ⟨d, fun n ↦ hd _ ⟨n, rfl⟩⟩
  have hcof {c : Level} (hc : c < δ) : ∃ n, c ≤ (t n).1 := by
    by_contra! hn
    exact hmin c hn hc
  let F (c : Level) : Bool := if h : ∃ n, c ≤ (t n).1 then (t h.choose).2 c else false
  have hF (n : ℕ) (c : Level) (hc : c ≤ (t n).1) : F c = (t n).2 c := by
    have h : ∃ n, c ≤ (t n).1 := ⟨n, hc⟩
    simp only [F, h, ↓reduceDIte]
    rcases lt_trichotomy h.choose n with hl | he | hl
    · exact (hinc hl).2 c h.choose_spec
    · rw [he]
    · exact ((hinc hl).2 c hc).symm
  -- The two least nodes above all the nodes `t n`.
  let u (b : Bool) : Level × (Level → Bool) := (δ, Function.update F δ b)
  have hu (n : ℕ) (b : Bool) : Below (t n) (u b) := by
    refine ⟨(hδ n).le, fun c hc ↦ ?_⟩
    simp only [u, Function.update_of_ne (hc.trans_lt (hδ n)).ne]
    exact (hF n c hc).symm
  have hpick (n : ℕ) : ∃ k ∈ D n, k ∉ E (t n) ∧ ∀ b, k ∉ E (u b) := by
    have hfin : (⋃ b, E (u b) \ E (t n)).Finite := finite_iUnion fun b ↦ hmono _ _ (hu n b)
    obtain ⟨k, hk, hkf⟩ := ((hσ _ (hDinf n)).1.sdiff hfin).nonempty
    exact ⟨k, hk.1, hk.2, fun b hb ↦ hkf (mem_iUnion.mpr ⟨b, hb, hk.2⟩)⟩
  choose k hkD hkt hku using hpick
  have hkE {m n : ℕ} (h : m < n) : k n ∈ E (t m) := hsub h (hkD n)
  have hinj : Function.Injective k := by
    intro m n h
    rcases lt_trichotomy m n with hl | he | hl
    · exact (hkt m (h ▸ hkE hl)).elim
    · exact he
    · exact (hkt n (h ▸ hkE hl)).elim
  have hrange (n : ℕ) : range k ⊆* E (t n) := by
    refine ((finite_Iic n).image k).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact ⟨m, not_lt.mp fun hl ↦ hm (hkE hl), rfl⟩
  obtain ⟨r, hr, hr'⟩ := hno (range k) (infinite_range_of_injective hinj)
  by_cases h1 : ∃ n, Below r (t n)
  · obtain ⟨n, hn⟩ := h1
    exact hr ((hrange n).trans (hmono _ _ hn))
  by_cases h2 : ∃ n, ¬Below (t n) r
  · obtain ⟨n, hn⟩ := h2
    refine hr' (((hrange n).union (hdisj _ _ hn fun h ↦ h1 ⟨n, h⟩)).subset fun x hx ↦ ?_)
    by_cases hxt : x ∈ E (t n)
    · exact Or.inr ⟨hxt, hx.2⟩
    · exact Or.inl ⟨hx.1, hxt⟩
  push Not at h1 h2
  have hlt (n : ℕ) : (t n).1 < r.1 := by
    refine (h2 n).1.lt_of_ne fun he ↦ h1 n ⟨he.ge, fun c hc ↦ ((h2 n).2 c (hc.trans he.ge)).symm⟩
  have hδr : δ ≤ r.1 := not_lt.mp (hmin r.1 hlt)
  have hur : Below (u (r.2 δ)) r := by
    refine ⟨hδr, fun c hc ↦ ?_⟩
    rcases hc.eq_or_lt with rfl | hc
    · simp only [u, Function.update_self]
    · obtain ⟨n, hn⟩ := hcof hc
      simp only [u, Function.update_of_ne hc.ne]
      rw [hF n c hn, (h2 n).2 c hn]
  refine hr' ((hmono _ _ hur).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨hn, hku n _⟩

end TowerTree

open TowerTree

/-- There is a separable, sequentially compact, compact Hausdorff space with at least `2 ^ 𝔱`
points. -/
theorem exists_separable_seqCompact_compactum :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧
      SeqCompactSpace X ∧ 2 ^ towerNumber ≤ #X := by
  classical
  obtain ⟨C, hinf, hcongr, hle, hdisj⟩ := exists_tree
  let N := Level × (Level → Bool)
  let e (n : ℕ) : N → Bool := fun s ↦ decide (n ∈ C s.1 s.2)
  let K : Set (N → Bool) := closure (range e)
  have hK : IsClosed K := isClosed_closure
  have hKc : CompactSpace K := isCompact_iff_compactSpace.mp hK.isCompact
  have hmono (s r : N) (h : Below s r) : C r.1 r.2 ⊆* C s.1 s.2 := by
    rw [hcongr s.1 s.2 r.2 h.2]
    exact hle _ _ _ h.1
  have hinter (s r : N) (h : ¬Below s r) (h' : ¬Below r s) :
      (C s.1 s.2 ∩ C r.1 r.2).Finite := by
    obtain ⟨c, hs, hr, hne, hlt⟩ := exists_branching h h'
    refine ((hle _ _ s.2 hs).union (hle _ _ r.2 hr)).subset fun n hn ↦ ?_
    by_cases hns : n ∈ C c s.2
    · exact Or.inr ⟨hn.2, disjoint_left.mp (hdisj c s.2 r.2 hlt hne) hns⟩
    · exact Or.inl ⟨hn.1, hns⟩
  -- An open set containing finitely many of the points `e n` contains no other point of `K`.
  have hfin {U : Set (N → Bool)} (hU : IsOpen U) (h : {n | e n ∈ U}.Finite) : (K ∩ U).Finite := by
    refine (h.image e).subset ?_
    rw [← (h.image e).isClosed.closure_eq, inter_comm]
    refine hU.inter_closure.trans (closure_mono ?_)
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, hx, rfl⟩
  have hopen (s : N) (b : Bool) : IsOpen {x : N → Bool | x s = b} :=
    (isOpen_discrete ({b} : Set Bool)).preimage (continuous_apply (A := fun _ : N ↦ Bool) s)
  refine ⟨K, inferInstance, hKc, inferInstance, ?_, ?_, ?_⟩
  · refine ⟨range fun n ↦ ⟨e n, subset_closure ⟨n, rfl⟩⟩, countable_range _, fun y ↦ ?_⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
    exact y.property
  · rw [seqCompactSpace_iff]
    intro x _
    suffices h : ∃ y ∈ K, ∃ φ : ℕ → ℕ, StrictMono φ ∧
        Tendsto (fun n ↦ (x (φ n)).val) atTop (𝓝 y) by
      obtain ⟨y, hy, φ, hφ, ht⟩ := h
      exact ⟨⟨y, hy⟩, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr ht⟩
    by_cases hc : ∃ y, {n | x n = y}.Infinite
    · -- A constant subsequence.
      obtain ⟨y, hy⟩ := hc
      refine ⟨y, y.property, Nat.nth (· ∈ {n | x n = y}), Nat.nth_strictMono hy, ?_⟩
      refine tendsto_const_nhds.congr fun n ↦ ?_
      exact congrArg Subtype.val (Nat.nth_mem_of_infinite hy n).symm
    · push Not at hc
      have hpre {S : Set (N → Bool)} (hS : (K ∩ S).Finite) : {n | (x n).val ∈ S}.Finite := by
        refine (hS.biUnion fun y _ ↦ (show {n | (x n).val = y}.Finite from ?_)).subset
          fun n hn ↦ mem_iUnion₂.mpr ⟨(x n).val, ⟨(x n).property, hn⟩, rfl⟩
        by_cases hy : y ∈ K
        · exact (hc ⟨y, hy⟩).subset fun n hn ↦ Subtype.ext hn
        · exact finite_empty.subset fun n hn ↦ hy (hn ▸ (x n).property)
      let E (s : N) : Set ℕ := {n | (x n).val s = true}
      have hEmono (s r : N) (h : Below s r) : E r ⊆* E s := by
        have hs : {n | e n ∈ {x | x r = true} ∩ {x | x s = false}}.Finite :=
          (hmono s r h).subset fun n hn ↦ ⟨of_decide_eq_true hn.1, of_decide_eq_false hn.2⟩
        exact (hpre (hfin ((hopen r true).inter (hopen s false)) hs)).subset fun n hn ↦
          ⟨hn.1, Bool.eq_false_of_not_eq_true hn.2⟩
      have hEdisj (s r : N) (h : ¬Below s r) (h' : ¬Below r s) : (E s ∩ E r).Finite := by
        have hs : {n | e n ∈ {x | x s = true} ∩ {x | x r = true}}.Finite :=
          (hinter s r h h').subset fun n hn ↦ ⟨of_decide_eq_true hn.1, of_decide_eq_true hn.2⟩
        exact (hpre (hfin ((hopen s true).inter (hopen r true)) hs)).subset fun n hn ↦ hn
      obtain ⟨D, hD, hDE⟩ := exists_undivided hEmono hEdisj
      let φ := Nat.nth (· ∈ D)
      have hφ : StrictMono φ := Nat.nth_strictMono hD
      have hφD (n : ℕ) : φ n ∈ D := Nat.nth_mem_of_infinite hD n
      have hlim (s : N) : ∃ b, ∀ᶠ n in atTop, (x (φ n)).val s = b := by
        have hev {T : Set ℕ} (hT : T.Finite) : ∀ᶠ n in atTop, φ n ∉ T :=
          hφ.tendsto_atTop.eventually (Nat.cofinite_eq_atTop ▸ hT.compl_mem_cofinite)
        rcases hDE s with h | h
        · refine ⟨true, (hev h).mono fun n hn ↦ ?_⟩
          by_contra hne
          exact hn ⟨hφD n, hne⟩
        · refine ⟨false, (hev h).mono fun n hn ↦ ?_⟩
          by_contra hne
          exact hn ⟨hφD n, Bool.eq_true_of_ne_false hne⟩
      choose y hy using hlim
      have ht : Tendsto (fun n ↦ (x (φ n)).val) atTop (𝓝 y) := tendsto_pi_nhds.mpr fun s ↦
        tendsto_const_nhds.congr' ((hy s).mono fun _ h ↦ h.symm)
      exact ⟨y, hK.mem_of_tendsto ht (Eventually.of_forall fun n ↦ (x (φ n)).property), φ, hφ, ht⟩
  · -- Each branch gives a point.
    have hbranch (f : Level → Bool) : ∃ y : K, ∀ (s : N) (b : Bool) (a : Level),
        (∀ n ∈ C a f, e n s = b) → y.val s = b := by
      let G (a : Level) : Filter ℕ := cofinite ⊓ 𝓟 (C a f)
      have hG (a : Level) : (G a).NeBot := cofinite_inf_principal_neBot_iff.mpr (hinf a f)
      have hanti : Antitone G := fun a b hab ↦ by
        refine le_inf inf_le_left (le_principal_iff.mpr ?_)
        have h1 : (C b f \ C a f)ᶜ ∈ G b := mem_inf_of_left (hle b a f hab).compl_mem_cofinite
        have h2 : C b f ∈ G b := mem_inf_of_right (mem_principal_self _)
        filter_upwards [h1, h2] with n hn hn'
        by_contra h
        exact hn ⟨hn', h⟩
      have : (⨅ a, G a).NeBot := iInf_neBot_of_directed' hanti.directed_ge hG
      let W := Ultrafilter.of (⨅ a, G a)
      let e' (n : ℕ) : K := ⟨e n, subset_closure ⟨n, rfl⟩⟩
      obtain ⟨y, hy⟩ : ∃ y, Tendsto e' W (𝓝 y) := ⟨_, (W.map e').le_nhds_lim⟩
      refine ⟨y, fun s b a h ↦ ?_⟩
      have h1 : C a f ∈ (W : Filter ℕ) :=
        (Ultrafilter.of_le _) (mem_iInf_of_mem a (mem_inf_of_right (mem_principal_self _)))
      have h2 : Tendsto (fun n ↦ e n s) W (𝓝 (y.val s)) :=
        ((continuous_apply s).comp continuous_subtypeVal).continuousAt.tendsto.comp hy
      exact tendsto_nhds_unique h2 (tendsto_const_nhds.congr' (mem_of_superset h1 fun n hn ↦
        (h n hn).symm))
    choose y hy using hbranch
    have hinj : Function.Injective y := by
      intro f g hfg
      by_contra hne
      obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min {a | f a ≠ g a} (Function.ne_iff.mp hne)
      have h1 := hy f (a, f) true a fun n hn ↦ decide_eq_true hn
      have h2 := hy g (a, f) false a fun n hn ↦ decide_eq_false fun hn' ↦
        disjoint_left.mp (hdisj a f g (fun c hc ↦ not_not.mp fun h ↦ hmin c h hc) ha) hn' hn
      rw [hfg, h2] at h1
      exact Bool.false_ne_true h1
    have := mk_le_of_injective hinj
    rwa [mk_pi, prod_const, lift_id, lift_id, mk_bool, mk_toType_towerLength] at this

/-- Every separable sequentially compact compact Hausdorff space has at most `𝔠` points. -/
@[expose] def SeparableSeqCompactCardinality : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [SeqCompactSpace X], #X ≤ 𝔠

/-- If every separable sequentially compact compact Hausdorff space has at most `𝔠` points then
`2 ^ 𝔱 = 𝔠`. -/
theorem SeparableSeqCompactCardinality.two_pow_towerNumber (h : SeparableSeqCompactCardinality) :
    2 ^ towerNumber = 𝔠 := by
  refine le_antisymm ?_ ?_
  · obtain ⟨X, _, _, _, _, _, hX⟩ := exists_separable_seqCompact_compactum
    exact hX.trans (h X)
  · rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero aleph0_lt_towerNumber.le

/-- If `𝔱 = 𝔠` then some separable sequentially compact compact Hausdorff space has more than `𝔠`
points. -/
theorem not_separableSeqCompactCardinality_of_towerNumber_eq (ht : towerNumber = 𝔠) :
    ¬SeparableSeqCompactCardinality := fun h ↦
  (cantor 𝔠).ne' (ht ▸ h.two_pow_towerNumber)

/-- Under the continuum hypothesis some separable sequentially compact compact Hausdorff space has
more than `𝔠` points. -/
theorem not_separableSeqCompactCardinality_of_ch (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬SeparableSeqCompactCardinality :=
  not_separableSeqCompactCardinality_of_towerNumber_eq
    ((towerNumber_eq_aleph_one_of_continuum_eq hc).trans hc.symm)

/-- If `𝔠 < 2 ^ ℵ₁` then some separable sequentially compact compact Hausdorff space has more than
`𝔠` points. -/
theorem not_separableSeqCompactCardinality_of_lt_two_pow (hc : (𝔠 : Cardinal.{0}) < 2 ^ ℵ₁) :
    ¬SeparableSeqCompactCardinality := fun h ↦
  (hc.trans_le (power_le_power_left two_ne_zero aleph_one_le_towerNumber)).ne'
    h.two_pow_towerNumber

end TopologyByExample
