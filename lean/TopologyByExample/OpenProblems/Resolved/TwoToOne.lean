/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.Theorems.LeafBundle033

/-!
# Two-to-one images of the Čech-Stone remainder of ℕ under CH

We prove the result of A. Dow and G. Techanie, *Two to one continuous images
of ℕ⁎*. For a clopen set A in the domain, consider the closed set of fibres
meeting both A and its complement. If a decreasing sequence of compact sets
has intersection in this closed set, then some term is already contained
in it. Otherwise one can choose a countable discrete set of counterexamples,
split all their fibres simultaneously, and pass to a limit.

This observation gives both the recursion under CH and the finite decomposition
into layers on each of which the fibres can locally be split. The resulting image
has the separation and interior properties for Parovičenko's theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TwoToOne

open ClopenPatterns

section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private structure Hyp (f : X → Y) : Prop where
  cont : Continuous f
  two : ∀ y, (f ⁻¹' {y}).ncard = 2
  sep : CountableSeparation X

/-- Points whose fibres meet both sides of a clopen set. -/
private def split (f : X → Y) (A : Clopens X) : Set Y :=
  f '' (A : Set X) ∩ f '' (A : Set X)ᶜ

variable {f : X → Y} (h : Hyp f)

include h

private theorem fibre (y : Y) :
    ∃ a b : X, a ≠ b ∧ f a = y ∧ f b = y ∧ ∀ z : X, f z = y → z = a ∨ z = b := by
  obtain ⟨a, b, hab, he⟩ := (ncard_eq_two (s := f ⁻¹' {y})).mp (Hyp.two h y)
  have hp (z : X) : f z = y ↔ z = a ∨ z = b := by
    change z ∈ f ⁻¹' {y} ↔ _
    rw [he, mem_insert_iff, mem_singleton_iff]
  exact ⟨a, b, hab, (hp a).mpr (.inl rfl), (hp b).mpr (.inr rfl), fun z ↦ (hp z).mp⟩

private theorem pair {y : Y} {x x' : X} (hx : f x = y) (hx' : f x' = y)
    (hne : x ≠ x') (z : X) (hz : f z = y) : z = x ∨ z = x' := by
  obtain ⟨a, b, _, _, _, hp⟩ := fibre h y
  rcases hp x hx with rfl | rfl <;> rcases hp x' hx' with rfl | rfl <;>
    first | exact (hne rfl).elim | exact hp z hz | exact (hp z hz).symm

variable [CompactSpace X] [T2Space Y]

private theorem closed_split (A : Clopens X) : IsClosed (split f A) :=
  (A.isClosed.isCompact.image h.cont).isClosed.inter
    (A.isClopen.compl.isClosed.isCompact.image h.cont).isClosed

private theorem closed_diff (B A : Clopens X) : IsClosed (split f B \ split f A) := by
  let T (C : Set X) := f '' ((B : Set X) ∩ C) ∩ f '' ((B : Set X)ᶜ ∩ C)
  have hc (C : Set X) (hC : IsClosed C) : IsClosed (T C) :=
    ((B.isClosed.inter hC).isCompact.image h.cont).isClosed.inter
      ((B.isClopen.compl.isClosed.inter hC).isCompact.image h.cont).isClosed
  have he : split f B \ split f A = T A ∪ T (A : Set X)ᶜ := by
    ext y
    constructor
    · rintro ⟨⟨⟨x, hx, hxy⟩, ⟨z, hz, hzy⟩⟩, hn⟩
      by_cases ha : x ∈ A
      · have hza : z ∈ A := by
          by_contra hza
          exact hn ⟨⟨x, ha, hxy⟩, ⟨z, hza, hzy⟩⟩
        exact .inl ⟨⟨x, ⟨hx, ha⟩, hxy⟩, ⟨z, ⟨hz, hza⟩, hzy⟩⟩
      · have hza : z ∉ A := fun hza ↦ hn ⟨⟨z, hza, hzy⟩, ⟨x, ha, hxy⟩⟩
        exact .inr ⟨⟨x, ⟨hx, ha⟩, hxy⟩, ⟨z, ⟨hz, hza⟩, hzy⟩⟩
    · have hs (C : Set X) (hy : y ∈ T C) : y ∈ split f B ∧ ∀ t, f t = y → t ∈ C := by
        obtain ⟨⟨x, ⟨hx, hxc⟩, hxy⟩, ⟨z, ⟨hz, hzc⟩, hzy⟩⟩ := hy
        refine ⟨⟨⟨x, hx, hxy⟩, ⟨z, hz, hzy⟩⟩, fun t ht ↦ ?_⟩
        rcases pair h hxy hzy (fun e ↦ hz (e ▸ hx)) t ht with rfl | rfl <;> assumption
      rintro (ha | ha)
      · refine ⟨(hs _ ha).1, ?_⟩
        rintro ⟨_, ⟨x, hx, he⟩⟩
        exact hx ((hs _ ha).2 x he)
      · refine ⟨(hs _ ha).1, ?_⟩
        rintro ⟨⟨x, hx, he⟩, _⟩
        exact (hs _ ha).2 x he hx
  rw [he]
  exact (hc _ A.isClosed).union (hc _ A.isClopen.compl.isClosed)

omit [CompactSpace X] [T2Space Y] in
private theorem patch {S : Set Y} (hl : IsLindelof S)
    (loc : ∀ y : S, ∃ (U : Set Y) (C D : Clopens X), IsOpen U ∧ y.val ∈ U ∧
      ∀ z ∈ S, (∀ x, f x = z → (x ∈ C ↔ z ∈ U)) ∧ (z ∈ U → z ∈ split f D)) :
    ∃ B : Clopens X, S ⊆ split f B := by
  classical
  rcases S.eq_empty_or_nonempty with hs | ⟨y, hy⟩
  · exact ⟨⊥, hs ▸ empty_subset _⟩
  choose U C D ho hu hd using loc
  obtain ⟨r, hrc, hr⟩ := hl.elim_countable_subcover U ho
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hu ⟨z, hz⟩⟩)
  obtain ⟨t, ht, _⟩ := mem_iUnion₂.mp (hr hy)
  have : Nonempty r := ⟨⟨t, ht⟩⟩
  have : Countable r := hrc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat r
  let i (n : ℕ) := (e n).val
  let P (n : ℕ) : Set X :=
    (C (i n) : Set X) \ ⋃ k ∈ Finset.range n, (C (i k) : Set X)
  have hp (n : ℕ) : IsClopen (P n) :=
    (C (i n)).isClopen.diff (isClopen_biUnion_finset fun k _ ↦ (C (i k)).isClopen)
  have hdj {n m : ℕ} {x : X} (hn : x ∈ P n) (hm : x ∈ P m) : n ≤ m :=
    le_of_not_gt fun hg ↦ hn.2 (mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr hg, hm.1⟩)
  let L (n : ℕ) : Clopens X :=
    ⟨P n ∩ (D (i n) : Set X), (hp n).inter (D (i n)).isClopen⟩
  let R (n : ℕ) : Clopens X :=
    ⟨P n \ (D (i n) : Set X), (hp n).diff (D (i n)).isClopen⟩
  have hdLR : Disjoint (⋃ n, (L n : Set X)) (⋃ n, (R n : Set X)) := by
    refine disjoint_left.mpr fun x hx hx' ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx'
    have heq := le_antisymm (hdj hn.1 hm.1) (hdj hm.1 hn.1)
    subst m
    exact hm.2 hn.2
  obtain ⟨B, hL, hR⟩ := Hyp.sep h L R hdLR
  refine ⟨B, fun z hz ↦ ?_⟩
  have hex : ∃ n, z ∈ U (i n) := by
    obtain ⟨j, hj, hjz⟩ := mem_iUnion₂.mp (hr hz)
    obtain ⟨n, hn⟩ := he ⟨j, hj⟩
    exact ⟨n, by simpa only [i, hn]⟩
  let n := Nat.find hex
  have hn : z ∈ U (i n) := Nat.find_spec hex
  have hpz (x : X) (hx : f x = z) : x ∈ P n := by
    refine ⟨((hd (i n) z hz).1 x hx).mpr hn, ?_⟩
    intro hm
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp hm
    exact Nat.find_min hex (Finset.mem_range.mp hm) (((hd (i m) z hz).1 x hx).mp hxm)
  obtain ⟨⟨a, ha, haz⟩, ⟨b, hb, hbz⟩⟩ := (hd (i n) z hz).2 hn
  exact ⟨⟨a, hL (mem_iUnion.mpr ⟨n, ⟨hpz a haz, ha⟩⟩), haz⟩,
    ⟨b, hR (mem_iUnion.mpr ⟨n, ⟨hpz b hbz, hb⟩⟩), hbz⟩⟩

variable [ZeroDimensionalSpace X] [T2Space X]

omit [CompactSpace X] [T2Space Y] in
private theorem exists_split (y : Y) : ∃ A : Clopens X, y ∈ split f A := by
  obtain ⟨x, z, hxz, hx, hz, _⟩ := fibre h y
  obtain ⟨A, hA, hxa, hAz⟩ :=
    exists_isClopen_mem_of_isOpen (isClosed_singleton (x := z)).isOpen_compl hxz
  exact ⟨⟨A, hA⟩, ⟨x, hxa, hx⟩, ⟨z, fun hza ↦ hAz hza rfl, hz⟩⟩

private theorem descending [CompactSpace Y] (A : Clopens X) (K : ℕ → Set Y)
    (hc : ∀ n, IsClosed (K n)) (hm : Antitone K) (hi : (⋂ n, K n) ⊆ split f A) :
    ∃ n, K n ⊆ split f A := by
  classical
  by_contra! hn
  have hex (n : ℕ) : ∃ y, y ∈ K n ∧ y ∉ split f A := not_subset.mp (hn n)
  choose s hs hab using hex
  have hopen (y : range s) : ∃ U : Set Y, IsOpen U ∧ y.val ∈ U ∧
      ∀ z ∈ range s, z ∈ U → z = y.val := by
    obtain ⟨z, n, rfl⟩ := y
    have he : ∃ m, s n ∉ K m := by
      by_contra! hk
      exact hab n (hi (mem_iInter.mpr hk))
    obtain ⟨m, hm'⟩ := he
    let E := (s '' Iio m) \ {s n}
    have hE : E.Finite := ((finite_Iio m).image s).sdiff
    refine ⟨(K m ∪ E)ᶜ, ((hc m).union hE.isClosed).isOpen_compl, ?_, ?_⟩
    · rintro (hz | hz)
      · exact hm' hz
      · exact hz.2 rfl
    · rintro _ ⟨i, rfl⟩ hi'
      by_contra hne
      by_cases hlt : i < m
      · exact hi' (.inr ⟨⟨i, hlt, rfl⟩, hne⟩)
      · exact hi' (.inl (hm (le_of_not_gt hlt) (hs i)))
  obtain ⟨B, hb⟩ := patch h (countable_range s).isLindelof (by
    intro y
    obtain ⟨U, hu, hy, hUy⟩ := hopen y
    obtain ⟨D, hd⟩ := exists_split h y.val
    obtain ⟨C, hc, hcu⟩ := exists_clopen_between
      (isClosed_singleton.preimage h.cont).isCompact (hu.preimage h.cont)
      (preimage_mono (singleton_subset_iff.mpr hy))
    refine ⟨U, C, D, hu, hy, fun z hz ↦ ⟨fun x hx ↦ ?_, fun hzu ↦ (hUy z hz hzu).symm ▸ hd⟩⟩
    exact ⟨fun hxc ↦ hx ▸ (show f x ∈ U from hcu hxc), fun hzu ↦ hc (hx.trans (hUy z hz hzu))⟩)
  let T (n : ℕ) := K n ∩ (split f B \ split f A)
  have ht (n : ℕ) : IsClosed (T n) := (hc n).inter (closed_diff h B A)
  have ht' : Antitone T := fun _ _ hnm ↦ inter_subset_inter_left _ (hm hnm)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    T ht'.directed_ge (fun n ↦ ⟨s n, hs n, hb (mem_range_self n), hab n⟩)
    (fun n ↦ (ht n).isCompact) ht
  exact (mem_iInter.mp hz 0).2.2 (hi (mem_iInter.mpr fun n ↦ (mem_iInter.mp hz n).1))

variable [CompactSpace Y]

private def regularPart (f : X → Y) (K : Set Y) : Set Y :=
  {y | ∃ (A : Clopens X) (U : Set Y), IsOpen U ∧ y ∈ U ∧ U ∩ K ⊆ split f A}

omit h [CompactSpace X] [ZeroDimensionalSpace X] [T2Space X] [CompactSpace Y] [T2Space Y] in
private theorem open_regularPart (K : Set Y) : IsOpen (regularPart f K) := by
  rw [isOpen_iff_forall_mem_open]
  rintro y ⟨A, U, ho, hy, hu⟩
  exact ⟨U, fun _ hz ↦ ⟨A, U, ho, hz, hu⟩, ho, hy⟩

private theorem refine_step {K : Set Y} (hK : IsClosed K)
    (hn : Disjoint K (regularPart f K)) (A : Clopens X)
    {G : Set Y} (hc : IsClosed G) (hg : IsGδ G) (hne : (G ∩ K).Nonempty) :
    ∃ L : Set Y, IsClosed L ∧ IsGδ L ∧ (L ∩ K).Nonempty ∧ L ⊆ G ∧ Disjoint L (split f A) := by
  have hex : ¬ G ∩ K ⊆ split f A := by
    intro hall
    obtain ⟨V, hv, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
    choose W hw hwg hwv using fun n ↦ normal_exists_closure_subset hc (hv n)
      (he.subset.trans (iInter_subset V n))
    let T (n : ℕ) := (⋂ i ∈ Finset.range n, closure (W i)) ∩ K
    have ht (n : ℕ) : IsClosed (T n) :=
      (isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure).inter hK
    have hm : Antitone T := by
      intro n m hnm z hz
      exact ⟨mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hz.1 i
        (Finset.mem_range.mpr ((Finset.mem_range.mp hi).trans_le hnm)), hz.2⟩
    have hi : (⋂ n, T n) ⊆ split f A := by
      intro y hy
      refine hall ⟨he.symm.subset (mem_iInter.mpr fun n ↦ hwv n ?_), (mem_iInter.mp hy 0).2⟩
      exact mem_iInter₂.mp (mem_iInter.mp hy (n + 1)).1 n
        (Finset.mem_range.mpr (Nat.lt_succ_self _))
    obtain ⟨n, hn'⟩ := descending h A T ht hm hi
    obtain ⟨y, hgy, hky⟩ := hne
    refine disjoint_left.mp hn hky ⟨A, ⋂ i ∈ Finset.range n, W i,
      isOpen_biInter_finset fun i _ ↦ hw i, mem_iInter₂.mpr fun i _ ↦ hwg i hgy, ?_⟩
    exact fun z hz ↦ hn' ⟨mem_iInter₂.mpr fun i hi ↦
      subset_closure (mem_iInter₂.mp hz.1 i hi), hz.2⟩
  obtain ⟨y, ⟨hgy, hky⟩, hy⟩ := not_subset.mp hex
  obtain ⟨u, hu, hv, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := y)) (closed_split h A) (disjoint_singleton_left.mpr hy)
  refine ⟨G ∩ u ⁻¹' {(0 : ℝ)}, hc.inter (isClosed_singleton.preimage u.continuous),
    hg.inter ((IsGδ.singleton _).preimage u.continuous),
    ⟨y, ⟨hgy, hu (mem_singleton y)⟩, hky⟩, inter_subset_left, disjoint_left.mpr ?_⟩
  exact fun z hz hsz ↦ zero_ne_one ((show u z = 0 from hz.2).symm.trans (hv hsz))

omit h [CompactSpace X] [ZeroDimensionalSpace X] [T2Space X] [T2Space Y] in
private theorem meet {ι : Type} [LinearOrder ι] {K : Set Y} (hK : IsClosed K) (hk : K.Nonempty)
    (G : ι → Set Y) (hm : Antitone G) (hc : ∀ i, IsClosed (G i))
    (hne : ∀ i, (G i ∩ K).Nonempty) : ((⋂ i, G i) ∩ K).Nonempty := by
  cases isEmpty_or_nonempty ι with
  | inl he =>
    simpa only [iInter_of_empty, univ_inter]
  | inr _ =>
    have hm' : Antitone fun i ↦ G i ∩ K := fun _ _ h ↦ inter_subset_inter_left _ (hm h)
    have hc' := fun i ↦ (hc i).inter hK
    rw [iInter_inter]
    exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      _ hm'.directed_ge hne (fun i ↦ (hc' i).isCompact) hc'

private theorem has_regular (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hw : WeightAtMost X 𝔠) {K : Set Y} (hK : IsClosed K) (hk : K.Nonempty) :
    (K ∩ regularPart f K).Nonempty := by
  classical
  by_contra hn
  have hnk := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp hn)
  obtain ⟨A, ha⟩ := exists_clopen_enumeration_of_ch hch hw
  let Good (G : Set Y) := IsClosed G ∧ IsGδ G ∧ (G ∩ K).Nonempty
  have hs (a : OmegaOne) (old : Iio a → Set Y) :
      ∃ L : Set Y, (Antitone old ∧ ∀ i, Good (old i)) →
        Good L ∧ Disjoint L (split f (A a)) ∧ ∀ i, L ⊆ old i := by
    by_cases hg : Antitone old ∧ ∀ i, Good (old i)
    · have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
      obtain ⟨L, hl, hlg, hlk, hlo, hd⟩ := refine_step h hK hnk (A a)
        (isClosed_iInter fun i ↦ (hg.2 i).1)
        (IsGδ.iInter fun i ↦ (hg.2 i).2.1)
        (meet hK hk old hg.1 (fun i ↦ (hg.2 i).1) fun i ↦ (hg.2 i).2.2)
      exact ⟨L, fun _ ↦ ⟨⟨hl, hlg, hlk⟩, hd, fun i ↦ hlo.trans (iInter_subset _ i)⟩⟩
    · exact ⟨∅, fun h' ↦ (hg h').elim⟩
  choose g hg using hs
  let F : OmegaOne → Set Y := wellFounded_lt.fix fun a old ↦
    g a (fun i ↦ old i.val i.property)
  have hF (a : OmegaOne) : Good (F a) ∧ Disjoint (F a) (split f (A a)) ∧
      ∀ b < a, F a ⊆ F b := by
    induction a using
        (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction with
    | h a ih =>
      have hm : Antitone fun i : Iio a ↦ F i.val := by
        intro i j hij
        rcases eq_or_lt_of_le hij with he | hlt
        · exact he ▸ Subset.rfl
        · exact (ih j.val j.property).2.2 i.val hlt
      have he : F a = g a (fun i ↦ F i.val) := by
        unfold F
        rw [WellFounded.fix_eq]
      have ht := hg a (fun i ↦ F i.val) ⟨hm, fun i ↦ (ih i.val i.property).1⟩
      rw [he]
      exact ⟨ht.1, ht.2.1, fun b hb ↦ ht.2.2 ⟨b, hb⟩⟩
  have hm : Antitone F := by
    intro i j hij
    rcases eq_or_lt_of_le hij with rfl | hlt
    · exact Subset.rfl
    · exact (hF j).2.2 i hlt
  obtain ⟨y, hy, _⟩ := meet hK hk F hm (fun i ↦ (hF i).1.1) fun i ↦ (hF i).1.2.2
  obtain ⟨D, hd⟩ := exists_split h y
  obtain ⟨a, rfl⟩ := ha D
  exact disjoint_left.mp (hF a).2.1 (mem_iInter.mp hy a) hd

private theorem totallyDisconnected (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hw : WeightAtMost X 𝔠) : TotallyDisconnectedSpace Y := by
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton]
  intro p
  let K := connectedComponent p
  obtain ⟨y, hy, A, U, hu, hyu, ha⟩ := has_regular h hch hw
    (isClosed_connectedComponent (x := p)) ⟨p, mem_connectedComponent⟩
  have hone (q : Y) (hq : q ∈ K) : y = q := by
    by_contra hne
    obtain ⟨x, hx, hxy⟩ := (ha ⟨hyu, hy⟩).1
    have hv := hu.inter (isClosed_singleton (x := q)).isOpen_compl
    obtain ⟨D, hd, hxd, hdu⟩ :=
      exists_isClopen_mem_of_isOpen (A.isOpen.inter (hv.preimage h.cont))
        (show x ∈ _ from ⟨hx, show f x ∈ U ∩ {q}ᶜ from hxy.symm ▸ ⟨hyu, hne⟩⟩)
    let V := U \ f '' ((A : Set X) \ D)
    have hv' : IsOpen V :=
      hu.sdiff ((A.isClopen.diff hd).isClosed.isCompact.image h.cont).isClosed
    have hvd (z : Y) (hz : z ∈ K) (hzd : z ∈ f '' D) : z ∈ V := by
      obtain ⟨t, ht, htz⟩ := hzd
      have hzu : z ∈ U := htz ▸ (show f t ∈ U from (hdu ht).2.1)
      obtain ⟨a, ha', haz⟩ := (ha ⟨hzu, hz⟩).2
      refine ⟨hzu, ?_⟩
      rintro ⟨b, ⟨hb, hbd⟩, hbz⟩
      rcases pair h htz haz (fun e ↦ ha' (e ▸ (hdu ht).1)) b hbz with rfl | rfl
      · exact hbd ht
      · exact ha' hb
    have hcov : K ⊆ V ∪ (f '' D)ᶜ := by
      intro z hz
      by_cases hzd : z ∈ f '' D
      · exact .inl (hvd z hz hzd)
      · exact .inr hzd
    have hnq : q ∉ f '' D := by
      rintro ⟨a, hda, haq⟩
      exact (hdu hda).2.2 haq
    obtain ⟨z, hz, ⟨hzu, hzv⟩, hzd⟩ := isPreconnected_connectedComponent V _
      hv' (hd.isClosed.isCompact.image h.cont).isClosed.isOpen_compl hcov
      ⟨y, hy, hvd y hy ⟨x, hxd, hxy⟩⟩ ⟨q, hq, hnq⟩
    obtain ⟨a, haz, he⟩ := (ha ⟨hzu, hz⟩).1
    exact hzv ⟨a, ⟨haz, fun hda ↦ hzd ⟨a, hda, he⟩⟩, he⟩
  exact fun q hq z hz ↦ (hone q hq).symm.trans (hone z hz)

variable [ZeroDimensionalSpace Y]

private def layer (f : X → Y) : ℕ → Set Y
  | 0 => univ
  | n + 1 => layer f n \ regularPart f (layer f n)

omit h [CompactSpace X] [ZeroDimensionalSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]
    [ZeroDimensionalSpace Y] in
private theorem layer_closed (n : ℕ) : IsClosed (layer f n) := by
  induction n with
  | zero => exact isClosed_univ
  | succ n ih => exact ih.sdiff (open_regularPart _)

private theorem layers_empty (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hw : WeightAtMost X 𝔠) : ¬ (⋂ n, layer f n).Nonempty := by
  intro hn
  obtain ⟨y, hy, A, U, hu, hyu, ha⟩ :=
    has_regular h hch hw (isClosed_iInter layer_closed) hn
  obtain ⟨V, hv, hyv, hvu⟩ := exists_isClopen_mem_of_isOpen hu hyu
  let T (n : ℕ) := V ∩ layer f n
  have hm : Antitone (layer f) := antitone_nat_of_succ_le fun _ ↦ sdiff_subset
  have hm' : Antitone T := fun _ _ hnm ↦ inter_subset_inter_right _ (hm hnm)
  have hi : (⋂ n, T n) ⊆ split f A := fun z hz ↦
    ha ⟨hvu (mem_iInter.mp hz 0).1, mem_iInter.mpr fun n ↦ (mem_iInter.mp hz n).2⟩
  obtain ⟨n, hnt⟩ := descending h A T (fun n ↦ hv.isClosed.inter (layer_closed n)) hm' hi
  exact (mem_iInter.mp hy (n + 1)).2 ⟨A, V, hv.isOpen, hyv, hnt⟩

private theorem avoid_split (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hw : WeightAtMost X 𝔠) {S : Set Y} (hl : IsLindelof S)
    (A : Clopens X) (ha : Disjoint S (split f A)) : Disjoint (closure S) (split f A) := by
  refine disjoint_left.mpr fun y hy hya ↦ ?_
  have hly (n : ℕ) : y ∈ closure (S ∩ layer f n) := by
    induction n with
    | zero => simpa only [layer, inter_univ]
    | succ n ih =>
      by_contra hny
      obtain ⟨V, hv, hyv, hvc⟩ :=
        exists_isClopen_mem_of_isOpen isClosed_closure.isOpen_compl hny
      let T := S ∩ layer f n ∩ V
      have ht : IsLindelof T := (hl.inter_right (layer_closed n)).inter_right hv.isClosed
      have hr (z : T) : z.val ∈ regularPart f (layer f n) := by
        by_contra hn
        exact hvc z.property.2 (subset_closure ⟨z.property.1.1, z.property.1.2, hn⟩)
      obtain ⟨B, hb⟩ := patch h ht (by
        intro z
        obtain ⟨D, U, hu, hzu, hD⟩ := hr z
        obtain ⟨W, hw, hzw, hwu⟩ := exists_isClopen_mem_of_isOpen hu hzu
        exact ⟨W, ⟨f ⁻¹' W, hw.preimage h.cont⟩, D, hw.isOpen, hzw,
          fun u htu ↦ ⟨fun _ he ↦ he ▸ Iff.rfl, fun huw ↦ hD ⟨hwu huw, htu.1.2⟩⟩⟩)
      have hyt : y ∈ closure T := by
        refine mem_closure_iff.mpr fun U hu hyu ↦ ?_
        obtain ⟨x, ⟨hxu, hxv⟩, hx⟩ := mem_closure_iff.mp ih _ (hu.inter hv.isOpen) ⟨hyu, hyv⟩
        exact ⟨x, hxu, hx, hxv⟩
      have hsub : T ⊆ split f B \ split f A :=
        fun _ hz ↦ ⟨hb hz, disjoint_left.mp ha hz.1.1⟩
      exact (closure_minimal hsub (closed_diff h B A) hyt).2 hya
  exact layers_empty h hch hw ⟨y, mem_iInter.mpr fun n ↦
    closure_minimal inter_subset_right (layer_closed n) (hly n)⟩

private theorem lift_closure (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hw : WeightAtMost X 𝔠) {S : Set Y} (hl : IsLindelof S) {x : X}
    (hx : f x ∈ closure S) : x ∈ closure (f ⁻¹' S) := by
  by_contra hn
  obtain ⟨A, ha, hxa, has⟩ :=
    exists_isClopen_mem_of_isOpen isClosed_closure.isOpen_compl hn
  have hd : Disjoint S (f '' A) := by
    refine disjoint_left.mpr ?_
    rintro _ hy ⟨z, hz, rfl⟩
    exact has hz (subset_closure hy)
  have hu : S ⊆ f '' Aᶜ := by
    intro y hy
    obtain ⟨z, _, _, hz, _⟩ := fibre h y
    exact ⟨z, fun hza ↦ disjoint_left.mp hd hy ⟨z, hza, hz⟩, hz⟩
  have he := closure_minimal hu (ha.compl.isClosed.isCompact.image h.cont).isClosed hx
  exact disjoint_left.mp (avoid_split h hch hw hl ⟨A, ha⟩ (hd.mono_right inter_subset_left))
    hx ⟨⟨x, hxa, rfl⟩, he⟩

omit h [CompactSpace X] [ZeroDimensionalSpace X] [T2Space X] [T2Space Y]
    [ZeroDimensionalSpace Y] in
private theorem lindelof_compl {G : Set Y} (hg : IsGδ G) : IsLindelof Gᶜ := by
  obtain ⟨U, hu, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hg
  rw [compl_iInter]
  exact isLindelof_iUnion fun n ↦ (hu n).isClosed_compl.isLindelof

private theorem separation (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hw : WeightAtMost X 𝔠) : CountableSeparation Y := by
  apply DisjointOpenFsigmaClosures.countableSeparation
  intro U V hu hv hgu hgv hd
  have hdis := h.sep.disjointOpenFsigmaClosures _ _ (hu.preimage h.cont) (hv.preimage h.cont)
    (hgu.preimage h.cont) (hgv.preimage h.cont) (hd.preimage f)
  have hlu : IsLindelof U := compl_compl U ▸ lindelof_compl hgu
  have hlv : IsLindelof V := compl_compl V ▸ lindelof_compl hgv
  refine disjoint_left.mpr fun y hy hy' ↦ ?_
  obtain ⟨x, _, _, rfl, _⟩ := fibre h y
  exact disjoint_left.mp hdis (lift_closure h hch hw hlu hy) (lift_closure h hch hw hlv hy')

private theorem gdelta (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hw : WeightAtMost X 𝔠) (hx : InfiniteGdeltaInterior X) : InfiniteGdeltaInterior Y := by
  rintro G hg ⟨y, hy⟩ hf
  obtain ⟨x, _, _, rfl, _⟩ := fibre h y
  have hfin (z : Y) : (f ⁻¹' {z}).Finite := by
    obtain ⟨a, b, _, he⟩ := ncard_eq_two.mp (h.two z)
    rw [he]
    exact toFinite _
  refine hx _ (hg.preimage h.cont) ⟨x, hy⟩ ((hf.preimage' (fun z _ ↦ hfin z)).subset ?_)
  intro z hz
  rw [interior_eq_compl_closure_compl] at hz ⊢
  exact fun hc ↦ hz (lift_closure h hch hw (lindelof_compl hg) hc)

end

/-- TBE-OP-2597. Under CH every exactly two-to-one compact Hausdorff image of ℕ⁎
is homeomorphic to ℕ⁎. -/
public theorem homeomorphic (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BetaNatAndUltrafilters.TwoToOneImageBetaNatRemainderHomeomorphic := by
  intro Y t hc ht f hf hs htwo
  let e := Solutions.TbeOp2653.remainderHomeomorph
  have : CompactSpace BetaNatRemainder := e.symm.surjective.compactSpace e.symm.continuous
  have : ZeroDimensionalSpace BetaNatRemainder := zeroDimensionalSpace_of_isInducing e.isInducing
  have : Nonempty BetaNatRemainder := e.surjective.nonempty
  have : Nonempty Y := Nonempty.map f inferInstance
  have hX := CountableSeparation.of_homeomorph e StoneCechRemainder.countableSeparation
  have hG := InfiniteGdeltaInterior.of_isOpenEmbedding e.isOpenEmbedding
    StoneCechRemainder.infiniteGdeltaInterior
  have hw := WeightAtMost.of_homeomorph e StoneCechRemainder.weightAtMost_continuum
  have h : Hyp f := ⟨hf, fun y ↦ (htwo y).2, hX⟩
  have : TotallyDisconnectedSpace Y := totallyDisconnected h hch hw
  exact nonempty_homeomorph_of_ch hch (separation h hch hw) (gdelta h hch hw hG) hX hG
    (WeightAtMost.of_continuous_surjective aleph0_le_continuum hw hf hs) hw

end TopologyByExample.OpenProblems.Resolved.TwoToOne
