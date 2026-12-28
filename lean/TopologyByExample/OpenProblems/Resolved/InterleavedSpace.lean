/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.NbhdSystem
import TopologyByExample.Theorems.TinyBundle071
import TopologyByExample.OpenProblems.Resolved.Interleaved

/-!
# A strongly collectionwise Hausdorff Moore space that is not normal

Assume Martin's axiom for `σ`-centred posets and the failure of the continuum hypothesis. The
space consists of two copies of the set of increasing sequences of countable ordinals and of
isolated points, which are given by a number `n` and a pair of sequences that are linked at `n`:
they have different first terms, their terms are interleaved, and corresponding terms are close
with respect to a coding of the countable ordinals by reals. The `k`-th neighbourhood of a
sequence `h` in the first copy consists of the sequences of this copy that agree with `h` below
`k` and of the isolated points with `n ≥ k` whose first sequence agrees with `h` below `k`, and
similarly for the second copy.

The two copies are closed sets that cannot be separated, by an argument with trees of countable
ordinals in which every node has uncountably many successors. Each closed discrete set has a
discrete open expansion, because all finite powers of the set of reals are `Q`-sets.

The note on Problem D22 in the collection below records that such spaces exist if there is a
`Q`-set, with a reference to the work of C. Navy on para-Lindelöf Moore spaces.

## References

* E. Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas, 2003, Problem D22.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.InterleavedSpace

open QSetPowers Interleaved

/-- Increasing sequences of countable ordinals. -/
private abbrev Seq : Type := {f : ℕ → OmegaOne // StrictMono f}

/-- Two copies of the set of sequences, and pairs of sequences with a number. -/
private inductive Point : Type
  | line (i : Bool) (f : Seq)
  | pair (n : ℕ) (q : Bool → Seq)

open Point

private theorem eq_not : ∀ {i j : Bool}, ¬ j = i → i = !j := by decide

/-- The basic neighbourhoods. -/
private def ball (x : OmegaOne → ℕ → Bool) (k : ℕ) : Point → Set Point
  | line i h => {w | match w with
    | line j f => j = i ∧ Agree k f h
    | pair n q => k ≤ n ∧ Linked x n (q false) (q true) ∧ Agree k (q i) h}
  | pair n q => {pair n q}

variable {x : OmegaOne → ℕ → Bool}

private theorem line_mem {k : ℕ} {i j : Bool} {f h : Seq} :
    line j f ∈ ball x k (line i h) ↔ j = i ∧ Agree k f h := Iff.rfl

private theorem pair_mem {k n : ℕ} {i : Bool} {q : Bool → Seq} {h : Seq} :
    pair n q ∈ ball x k (line i h) ↔
      k ≤ n ∧ Linked x n (q false) (q true) ∧ Agree k (q i) h := Iff.rfl

private theorem mem_pair {k n : ℕ} {q : Bool → Seq} {w : Point} :
    w ∈ ball x k (pair n q) ↔ w = pair n q := Iff.rfl

private theorem linked_not {n : ℕ} {q : Bool → Seq} (h : Linked x n (q false) (q true))
    (i : Bool) : Linked x n (q i) (q !i) := by
  cases i
  exacts [h, h.symm]

/-- The neighbourhood system of the space. -/
private def system (x : OmegaOne → ℕ → Bool) : NbhdSystem Point where
  g n := ball x (n + 1)
  self n z := by
    cases z
    exacts [⟨rfl, fun _ _ ↦ rfl⟩, rfl]
  anti z m n hmn w hw := by
    cases z with
    | line i h =>
      cases w with
      | line j f => exact ⟨hw.1, hw.2.mono (Nat.succ_le_succ hmn)⟩
      | pair n' q => exact ⟨(Nat.succ_le_succ hmn).trans hw.1, hw.2.1,
          hw.2.2.mono (Nat.succ_le_succ hmn)⟩
    | pair n q => exact hw
  nbhd n z w hw := by
    cases z with
    | line i h =>
      cases w with
      | line j f =>
        obtain ⟨rfl, hf⟩ := hw
        refine ⟨n, fun u hu ↦ ?_⟩
        cases u
        exacts [⟨hu.1, hu.2.trans hf⟩, ⟨hu.1, hu.2.1, hu.2.2.trans hf⟩]
      | pair n' q => exact ⟨0, singleton_subset_iff.mpr hw⟩
    | pair n' q =>
      obtain rfl : w = pair n' q := hw
      exact ⟨0, fun _ h ↦ h⟩

/-- The space. -/
private def Space (_ : OmegaOne → ℕ → Bool) : Type := Point

/-- The neighbourhood system, for the type that carries the topology. -/
private def sys (x : OmegaOne → ℕ → Bool) : NbhdSystem (Space x) := system x

private instance : TopologicalSpace (Space x) := (sys x).topology

private instance : (sys x).Compatible := ⟨rfl⟩

private theorem exists_first (hx : Injective x) (f h : Seq) : ∃ p, ∀ n, p < n →
    ∀ a b : ℕ → OmegaOne, a 0 = f.val 0 → b 0 = h.val 0 → ¬ Linked x n a b := by
  by_cases h0 : f.val 0 = h.val 0
  · exact ⟨0, fun n _ a b ha hb hL ↦ hL.1 (ha.trans (h0.trans hb.symm))⟩
  · obtain ⟨p, hp⟩ := ne_iff.mp (hx.ne h0)
    refine ⟨p, fun n hn a b ha hb hL ↦ hp ?_⟩
    have := hL.2.1 0 (by omega) p hn
    rwa [ha, hb] at this

private theorem exists_disjoint (hx : Injective x) (n : ℕ) (z w : Point)
    (hw : w ∉ (sys x).g n z) : ∃ k, Disjoint ((sys x).g k w) ((sys x).g n z) := by
  cases w with
  | pair m q => exact ⟨0, disjoint_singleton_left.mpr hw⟩
  | line j f =>
    cases z with
    | pair m q =>
      exact ⟨m, disjoint_singleton_right.mpr fun h ↦ absurd h.1 (Nat.not_succ_le_self m)⟩
    | line i h =>
      by_cases hij : j = i
      · subst hij
        refine ⟨n, disjoint_left.mpr fun u hu hu' ↦ hw ⟨rfl, ?_⟩⟩
        cases u
        exacts [hu.2.symm.trans hu'.2, hu.2.2.symm.trans hu'.2.2]
      · obtain ⟨p, hp⟩ := exists_first hx f h
        refine ⟨p, disjoint_left.mpr fun u hu hu' ↦ ?_⟩
        cases u with
        | line i' f' => exact hij (hu.1.symm.trans hu'.1)
        | pair m q =>
          obtain rfl : i = !j := eq_not hij
          exact hp m hu.1 _ _ (hu.2.2 0 (Nat.succ_pos _)) (hu'.2.2 0 (Nat.succ_pos _))
            (linked_not hu.2.1 j)

private theorem t1Space : T1Space (Space x) := by
  refine (sys x).t1Space fun z w hzw ↦ ?_
  cases z with
  | pair n q => exact ⟨0, fun h ↦ hzw (show w = pair n q from h).symm⟩
  | line i h =>
    cases w with
    | pair n q => exact ⟨n, fun h ↦ absurd h.1 (Nat.not_succ_le_self n)⟩
    | line j f =>
      by_cases hij : j = i
      · subst hij
        have hne : f.val ≠ h.val := fun he ↦ hzw (by rw [Subtype.ext he])
        obtain ⟨p, hp⟩ := ne_iff.mp hne
        exact ⟨p, fun h ↦ hp (h.2 p (Nat.lt_succ_self p))⟩
      · exact ⟨0, fun h ↦ hij h.1⟩

private theorem isMooreSpace (hx : Injective x) : IsMooreSpace (Space x) := by
  refine ⟨(sys x).regularSpace (exists_disjoint hx), t1Space,
    fun n ↦ range ((sys x).g n), fun n ↦ ⟨?_, ?_⟩, fun z U hU hz ↦ ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (sys x).isOpen n z
  · exact eq_univ_of_forall fun z ↦ ⟨_, mem_range_self z, (sys x).self n z⟩
  · cases z with
    | pair m q =>
      refine ⟨m, sUnion_subset ?_⟩
      rintro _ ⟨⟨y, rfl⟩, hy⟩
      cases y with
      | line i h => exact absurd hy.1 (Nat.not_succ_le_self m)
      | pair m' q' =>
        rintro w rfl
        exact (show pair m q = pair m' q' from hy) ▸ hz
    | line i h =>
      obtain ⟨n, hn⟩ := (sys x).isOpen_iff.mp hU _ hz
      refine ⟨n, sUnion_subset ?_⟩
      rintro _ ⟨⟨y, rfl⟩, hy⟩
      cases y with
      | pair m' q' => exact (Point.noConfusion (show line i h = pair m' q' from hy))
      | line j f =>
        obtain ⟨rfl, hf⟩ := hy
        intro u hu
        refine hn ?_
        cases u
        exacts [⟨hu.1, hu.2.trans hf.symm⟩, ⟨hu.1, hu.2.1, hu.2.2.trans hf.symm⟩]

private theorem isClosed_line (i : Bool) : IsClosed (range (line i) : Set (Space x)) := by
  refine isOpen_compl_iff.mp ((sys x).isOpen_iff.mpr fun z hz ↦ ⟨0, ?_⟩)
  rintro _ hw ⟨f, rfl⟩
  cases z with
  | line j h => exact hz ⟨h, by rw [hw.1]⟩
  | pair n q => exact Point.noConfusion (show line i f = pair n q from hw)

private theorem not_normalSpace : ¬ NormalSpace (Space x) := by
  intro hN
  obtain ⟨U, V, hU, hV, hfU, hfV, hd⟩ := hN.normal _ _ (isClosed_line (x := x) false)
    (isClosed_line true) (by
      rw [disjoint_left]
      rintro _ ⟨f, rfl⟩ ⟨h, hh⟩
      exact Bool.noConfusion (Point.line.inj hh).1)
  choose u hu using fun f : Seq ↦ (sys x).isOpen_iff.mp hU (line false f) (hfU ⟨f, rfl⟩)
  choose v hv using fun f : Seq ↦ (sys x).isOpen_iff.mp hV (line true f) (hfV ⟨f, rfl⟩)
  classical
  obtain ⟨a, b, n, ha, hb, hKa, hKb, hL⟩ := exists_linked x fun f ↦
    if hf : StrictMono f then max (u ⟨f, hf⟩) (v ⟨f, hf⟩) + 1 else 0
  rw [dite_eq_left ha] at hKa
  rw [dite_eq_left hb] at hKb
  let q : Bool → Seq := fun i ↦ if i then ⟨b, hb⟩ else ⟨a, ha⟩
  refine disjoint_left.mp hd (hu ⟨a, ha⟩ (a := pair n q) ⟨?_, hL, fun _ _ ↦ rfl⟩)
    (hv ⟨b, hb⟩ ⟨?_, hL, fun _ _ ↦ rfl⟩)
  · exact (Nat.succ_le_succ (le_max_left _ _)).trans hKa
  · exact (Nat.succ_le_succ (le_max_right _ _)).trans hKb

private theorem exists_isolating {X : Type} [TopologicalSpace X] {D : Set X} (hD : IsClosed D)
    (hd : IsDiscrete D) (z : X) : ∃ W, IsOpen W ∧ z ∈ W ∧ W ∩ D ⊆ {z} := by
  by_cases hz : z ∈ D
  · obtain ⟨W, hW, hzW, h⟩ := FirstCountableCwh.exists_isOpen_inter_subsingleton hD hd z
    exact ⟨W, hW, hzW, fun w hw ↦ h hw ⟨hzW, hz⟩⟩
  · exact ⟨Dᶜ, hD.isOpen_compl, hz, fun w hw ↦ (hw.1 hw.2).elim⟩

private theorem stronglyCollectionwiseHausdorff (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) (hx : Injective x) :
    PearlTopologyProceedings2.IsStronglyCollectionwiseHausdorff (Space x) := by
  classical
  intro D hD hd
  let C (i : Bool) : Set (ℕ → OmegaOne) := {f | ∃ hf : StrictMono f, line i ⟨f, hf⟩ ∈ D}
  have hiso i (f : ℕ → OmegaOne) : ∃ c, ∀ hf : StrictMono f,
      (sys x).g c (line i ⟨f, hf⟩) ∩ D ⊆ {line i ⟨f, hf⟩} := by
    by_cases hf : StrictMono f
    · obtain ⟨W, hW, hz, h⟩ := exists_isolating hD hd (line i ⟨f, hf⟩ : Space x)
      obtain ⟨c, hc⟩ := (sys x).isOpen_iff.mp hW _ hz
      exact ⟨c, fun _ ↦ (inter_subset_inter_left _ hc).trans h⟩
    · exact ⟨0, fun h ↦ (hf h).elim⟩
  choose c hc using hiso
  have hcC i g (hg : StrictMono g) h (hh : h ∈ C i) (ha : Agree (c i g + 1) h g) : h = g := by
    obtain ⟨hh, hhD⟩ := hh
    have h1 : (line i ⟨h, hh⟩ : Point) = line i ⟨g, hg⟩ := hc i g hg ⟨⟨rfl, ha⟩, hhD⟩
    exact congrArg Subtype.val (Point.line.inj h1).2
  choose k l hkl using fun i ↦ exists_radii hMA hCH hx (C := C i) (fun h hh ↦ hh.1) (hcC i)
  let R (i : Bool) (h : ℕ → OmegaOne) : ℕ := k i h ⊔ c i h ⊔ l (!i) h
  have hRk i h : k i h ≤ R i h := le_sup_left.trans le_sup_left
  have hRc i h : c i h ≤ R i h := le_sup_right.trans le_sup_left
  have hRl i h : l (!i) h ≤ R i h := le_sup_right
  -- Two members of one copy are not close to a common sequence.
  have same {i} {h h' s : ℕ → OmegaOne} (hh : h ∈ C i) (hh' : h' ∈ C i)
      (h1 : Agree (R i h + 1) s h) (h2 : Agree (R i h' + 1) s h') : h = h' := by
    wlog hle : R i h ≤ R i h' generalizing h h'
    · exact (this hh' hh h2 h1 (le_of_not_ge hle)).symm
    have h3 : Agree (R i h + 1) h' h := (h2.mono (Nat.succ_le_succ hle)).symm.trans h1
    exact (hcC i h hh.1 h' hh' (h3.mono (Nat.succ_le_succ (hRc i h)))).symm
  -- Members of different copies are not close to a linked pair.
  have diff {i n} {h g : ℕ → OmegaOne} {q : Bool → Seq} {m : ℕ} (hh : h ∈ C i) (hg : StrictMono g)
      (hL : Linked x n (q false) (q true)) (h1 : Agree (R i h + 1) (q i) h) (hn : R i h + 1 ≤ n)
      (h2 : Agree (m + 1) (q !i) g) (hm : m + 1 ≤ n) (hlm : l i g ≤ m) : False :=
    hkl i h hh g hg _ _ n (h1.mono ((hRk i h).trans (Nat.le_succ _)))
      (h2.mono (hlm.trans (Nat.le_succ _))) (((hRk i h).trans (Nat.le_succ _)).trans hn)
      ((hlm.trans (Nat.le_succ _)).trans hm) (linked_not hL i)
  let ρ : Point → ℕ
    | line i h => R i h
    | pair _ _ => 0
  let U (d : D) : Set (Space x) := (sys x).g (ρ d.val) d.val \ (D \ {d.val})
  have hUo d : IsOpen (U d) := ((sys x).isOpen _ _).sdiff
    (FirstCountableCwh.isClosed_of_subset_of_isDiscrete hD hd sdiff_subset)
  refine ⟨U, fun d ↦ ⟨hUo d, (sys x).self _ _, fun h ↦ h.2 rfl⟩, fun z ↦ ?_⟩
  cases z with
  | pair n q =>
    refine ⟨{pair n q}, (sys x).isOpen 0 (pair n q), rfl, ?_⟩
    rintro d d' ⟨_, rfl, hd1, hd2⟩ ⟨_, rfl, hd1', hd2'⟩
    refine Subtype.ext ?_
    by_cases hD' : (pair n q : Point) ∈ D
    · have h1 : (pair n q : Point) = d.val := by_contra fun h ↦ hd2 ⟨hD', h⟩
      have h2 : (pair n q : Point) = d'.val := by_contra fun h ↦ hd2' ⟨hD', h⟩
      exact h1.symm.trans h2
    · obtain ⟨d, hdD⟩ := d
      obtain ⟨d', hdD'⟩ := d'
      cases d with
      | pair m r => exact (hD' ((show pair n q = pair m r from hd1) ▸ hdD)).elim
      | line i h =>
        cases d' with
        | pair m r => exact (hD' ((show pair n q = pair m r from hd1') ▸ hdD')).elim
        | line j h' =>
          have hh : h.val ∈ C i := ⟨h.prop, hdD⟩
          have hh' : h'.val ∈ C j := ⟨h'.prop, hdD'⟩
          by_cases hij : j = i
          · subst hij
            have := same hh hh' hd1.2.2 hd1'.2.2
            exact congrArg (line j) (Subtype.ext this)
          · obtain rfl : j = !i := eq_not (Ne.symm hij)
            refine (diff hh hh'.1 hd1.2.1 hd1.2.2 hd1.1 hd1'.2.2 hd1'.1 ?_).elim
            simpa using hRl (!i) h'
  | line i g =>
    let l₀ := c i g ⊔ l (!i) g
    refine ⟨(sys x).g l₀ (line i g), (sys x).isOpen _ _, (sys x).self _ _, ?_⟩
    have key (d : D) (hne : ((sys x).g l₀ (line i g) ∩ U d).Nonempty) :
        ∃ h : Seq, d.val = line i h ∧ Agree (R i h + 1) g h := by
      obtain ⟨w, hw, hw', -⟩ := hne
      obtain ⟨d, hdD⟩ := d
      cases d with
      | pair m r =>
        obtain rfl : w = pair m r := hw'
        have := hc i g g.prop ⟨(sys x).anti _ (le_sup_left : c i g ≤ l₀) hw, hdD⟩
        exact Point.noConfusion (show pair m r = line i g from this)
      | line j h =>
        have hh : h.val ∈ C j := ⟨h.prop, hdD⟩
        by_cases hij : j = i
        · subst hij
          refine ⟨h, rfl, ?_⟩
          obtain ⟨s, hs, hs'⟩ : ∃ s : ℕ → OmegaOne, Agree (l₀ + 1) s g ∧
              Agree (R j h + 1) s h := by
            cases w
            exacts [⟨_, hw.2, hw'.2⟩, ⟨_, hw.2.2, hw'.2.2⟩]
          obtain hle | hlt := le_total (R j h) l₀
          · exact (hs.mono (Nat.succ_le_succ hle)).symm.trans hs'
          · have h1 : Agree (l₀ + 1) h g := (hs'.mono (Nat.succ_le_succ hlt)).symm.trans hs
            have h2 := hcC j g g.prop h hh (h1.mono (Nat.succ_le_succ le_sup_left))
            exact fun p _ ↦ (congrFun h2 p).symm
        · obtain rfl : i = !j := eq_not hij
          cases w with
          | line j' f => exact (hij (hw'.1.symm.trans hw.1)).elim
          | pair n q =>
            refine (diff hh g.prop hw'.2.1 hw'.2.2 hw'.1 hw.2.2 hw.1 ?_).elim
            have : l (!!j) g ≤ l₀ := le_sup_right
            simpa using this
    intro d d' h1 h2
    obtain ⟨h, hdh, ha⟩ := key d h1
    obtain ⟨h', hdh', ha'⟩ := key d' h2
    refine Subtype.ext ?_
    rw [hdh, hdh']
    have hh : h.val ∈ C i := ⟨h.prop, hdh ▸ d.property⟩
    have hh' : h'.val ∈ C i := ⟨h'.prop, hdh' ▸ d'.property⟩
    exact congrArg (line i) (Subtype.ext (same hh hh' ha ha'))

/-- Under Martin's axiom for `σ`-centred posets and the failure of the continuum hypothesis there is
a strongly collectionwise Hausdorff Moore space that is not normal. -/
public theorem op1280_of_ma (h : SuslinLine.ExistsBinarySouslinTree ∧
    SetTheory.MartinsAxiomSigmaCentredFull ∧ ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    PearlTopologyProceedings2.RudinE7StronglyCwhNonNormalMooreSpace := by
  obtain ⟨x, hx⟩ := exists_points
  exact ⟨Space x, inferInstance, isMooreSpace hx,
    stronglyCollectionwiseHausdorff h.2.1 h.2.2.1 hx, not_normalSpace⟩

end TopologyByExample.OpenProblems.Resolved.InterleavedSpace
