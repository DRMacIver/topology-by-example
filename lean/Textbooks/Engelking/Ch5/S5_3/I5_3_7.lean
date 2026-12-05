import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_3.I5_3_5
import Engelking.Ch5.S5_3.I5_3_6
open Set Topology
namespace Engelking

universe u

/-- Auxiliary set for the inductive step. `wSet f U G s` consists of the points `x` with `f x ∈ U s`
such that every point of the fibre over `f x` lies in some `G t` with `s ≤ t`. -/
private def wSet {X Y S : Type*} [LinearOrder S] (f : X → Y) (U : S → Set Y) (G : S → Set X) (s : S) :
    Set X :=
  {x | f x ∈ U s ∧ ∀ w, f w = f x → ∃ t, s ≤ t ∧ w ∈ G t}

private lemma mem_wSet_iff {X Y S : Type*} [LinearOrder S] {f : X → Y} {U : S → Set Y}
    {G : S → Set X} {s : S} {x : X} :
    x ∈ wSet f U G s ↔ f x ∈ U s ∧ ∀ w, f w = f x → ∃ t, s ≤ t ∧ w ∈ G t :=
  Iff.rfl

/-- A family which is an open point-finite cover of `X` refining `f⁻¹(U)`. -/
private abbrev GoodFam {X Y S : Type*} [TopologicalSpace X] (f : X → Y) (U : S → Set Y)
    (G : S → Set X) : Prop :=
  IsOpenCover G ∧ PointFinite G ∧ ∀ s, G s ⊆ f ⁻¹' U s

private lemma isOpen_wSet {X Y S : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder S]
    {f : X → Y} (hf : IsClosedMapping f) {U : S → Set Y} (hU : ∀ s, IsOpen (U s))
    {G : S → Set X} (hG : ∀ t, IsOpen (G t)) (s : S) : IsOpen (wSet f U G s) := by
  have hE : IsClosed {w : X | ∀ t, s ≤ t → w ∉ G t} := by
    have h : {w : X | ∀ t, s ≤ t → w ∉ G t} = ⋂ t, ⋂ (_ : s ≤ t), (G t)ᶜ := by
      ext w
      simp
    rw [h]
    exact isClosed_iInter fun t => isClosed_iInter fun _ => (hG t).isClosed_compl
  have hfE : IsClosed (f '' {w : X | ∀ t, s ≤ t → w ∉ G t}) := hf.2 _ hE
  have h : wSet f U G s = f ⁻¹' U s ∩ f ⁻¹' (f '' {w : X | ∀ t, s ≤ t → w ∉ G t})ᶜ := by
    ext x
    rw [mem_wSet_iff]
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨h1, ?_⟩
      rintro ⟨w, hw, hfw⟩
      obtain ⟨t, ht, hwt⟩ := h2 w hfw
      exact hw t ht hwt
    · rintro ⟨h1, h2⟩
      refine ⟨h1, fun w hfw => ?_⟩
      by_contra hc
      exact h2 ((Set.mem_image _ _ _).2 ⟨w, fun t ht hwt => hc ⟨t, ht, hwt⟩, hfw⟩)
  rw [h]
  exact ((hU s).preimage hf.1).inter (hfE.isOpen_compl.preimage hf.1)

private lemma cover_wSet {X Y S : Type*} [TopologicalSpace X] [TopologicalSpace Y] [LinearOrder S]
    [WellFoundedLT S]
    {f : X → Y} {U : S → Set Y} (hU : IsOpenCover U) {G : S → Set X} (hG : IsOpenCover G)
    (hGU : ∀ t, G t ⊆ f ⁻¹' U t) : ⋃ s, wSet f U G s = univ := by
  have hGc : ⋃ t, G t = univ := hG.1
  have hUc : ⋃ s, U s = univ := hU.1
  refine Set.eq_univ_of_forall fun x => ?_
  have hne : ({s : S | f x ∈ U s}).Nonempty := by
    have hx : f x ∈ ⋃ s, U s := by rw [hUc]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact ⟨s, hs⟩
  obtain ⟨s, hs, hmin⟩ := WellFounded.has_min wellFounded_lt _ hne
  refine mem_iUnion.2 ⟨s, ?_⟩
  refine mem_wSet_iff.2 ⟨hs, fun w hfw => ?_⟩
  have hw : w ∈ ⋃ t, G t := by rw [hGc]; exact mem_univ _
  obtain ⟨t, hwt⟩ := mem_iUnion.1 hw
  refine ⟨t, ?_, hwt⟩
  by_contra hlt
  push Not at hlt
  have h1 : f x ∈ U t := by
    rw [← hfw]
    exact hGU t hwt
  exact hmin t h1 hlt

/-- One inductive step: from an open point-finite cover `G` of `X` refining `f⁻¹(U)`, produce the next
such cover `G'` with `G' s ⊆ wSet f U G s` (the book's (9), together with (7) and (8)). -/
private lemma exists_good_next {X Y S : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [LinearOrder S] [WellFoundedLT S]
    (hX : IsWeaklyParacompact X) {f : X → Y} (hf : IsClosedMapping f) {U : S → Set Y}
    (hU : IsOpenCover U) {G : S → Set X} (hG : GoodFam f U G) :
    ∃ G' : S → Set X, GoodFam f U G' ∧ ∀ s, G' s ⊆ wSet f U G s := by
  have hWc : IsOpenCover (wSet f U G) :=
    ⟨cover_wSet hU hG.1 hG.2.2, fun s => isOpen_wSet hf hU.2 hG.1.2 s⟩
  obtain ⟨V, hVc, hVpf, hVsub⟩ :=
    exists_pointFinite_openCover_subset_of_isWeaklyParacompact hX _ hWc
  exact ⟨V, ⟨hVc, hVpf, fun s x hx => (mem_wSet_iff.1 (hVsub s hx)).1⟩, fun s => hVsub s⟩

/-- The whole sequence of covers `H 0, H 1, …` (the book's `𝒢_1, 𝒢_2, …`, indexed from `0`). -/
private lemma exists_levels {X Y S : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [LinearOrder S] [WellFoundedLT S]
    (hX : IsWeaklyParacompact X) {f : X → Y} (hf : IsClosedMapping f) {U : S → Set Y}
    (hU : IsOpenCover U) :
    ∃ H : ℕ → S → Set X, (∀ n, GoodFam f U (H n)) ∧ ∀ n s, H (n + 1) s ⊆ wSet f U (H n) s := by
  have hpre : IsOpenCover (fun s => f ⁻¹' U s) := by
    refine ⟨Set.eq_univ_of_forall fun x => ?_, fun s => (hU.2 s).preimage hf.1⟩
    have hc : ⋃ s, U s = univ := hU.1
    have hx : f x ∈ ⋃ s, U s := by rw [hc]; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨s, hs⟩
  obtain ⟨G0, hG0c, hG0pf, hG0sub⟩ :=
    exists_pointFinite_openCover_subset_of_isWeaklyParacompact hX _ hpre
  have hstep : ∀ G : {G : S → Set X // GoodFam f U G},
      ∃ G' : {G : S → Set X // GoodFam f U G}, ∀ s, G'.1 s ⊆ wSet f U G.1 s := by
    intro G
    obtain ⟨G', hG', hsub⟩ := exists_good_next hX hf hU G.2
    exact ⟨⟨G', hG'⟩, hsub⟩
  choose step hstep' using hstep
  let seq : ℕ → {G : S → Set X // GoodFam f U G} := fun n =>
    Nat.rec (motive := fun _ => {G : S → Set X // GoodFam f U G})
      ⟨G0, hG0c, hG0pf, hG0sub⟩ (fun _ g => step g) n
  exact ⟨fun n => (seq n).1, fun n => (seq n).2, fun n s => hstep' (seq n) s⟩

/-- The indexed refinement of the book's proof of 5.3.7: a cover `W` of `Y` indexed by `S × ℕ`,
refining `U`, whose members with a fixed second index form a point-finite family. -/
private lemma exists_indexed_refinement {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {S : Type u} [LinearOrder S] [WellFoundedLT S]
    (hX : IsWeaklyParacompact X) (f : X → Y) (hf : IsClosedMapping f)
    (hsurj : Function.Surjective f) (U : S → Set Y) (hU : IsOpenCover U) :
    ∃ W : S × ℕ → Set Y, IsOpenCover W ∧ (∀ p, W p ⊆ U p.1) ∧
      ∀ n, PointFinite (fun s : S => W (s, n)) := by
  obtain ⟨H, hH, hHnext⟩ := exists_levels hX hf hU
  have hcovH : ∀ n, ⋃ s, H n s = univ := fun n => (hH n).1.1
  have hpf : ∀ n, PointFinite (H n) := fun n => (hH n).2.1
  have hsub : ∀ n s, H n s ⊆ f ⁻¹' U s := fun n s => (hH n).2.2 s
  have hopen : ∀ n s, IsOpen (H n s) := fun n s => (hH n).1.2 s
  -- The covering property: every fibre lies inside a single member `H n s`.
  have hcover : ∀ y : Y, ∃ (s : S) (n : ℕ), ∀ z : X, f z = y → z ∈ H n s := by
    intro y
    obtain ⟨P, hP⟩ : ∃ P : Set S, ∀ s, s ∈ P ↔
        ∃ (j : ℕ) (z : X), f z = y ∧ ∀ t, s < t → z ∉ H j t :=
      ⟨{s : S | ∃ (j : ℕ) (z : X), f z = y ∧ ∀ t, s < t → z ∉ H j t}, fun s => Iff.rfl⟩
    have hPne : P.Nonempty := by
      obtain ⟨z0, hz0⟩ := hsurj y
      have hz : z0 ∈ ⋃ t, H 0 t := by rw [hcovH 0]; exact mem_univ _
      obtain ⟨t0, ht0⟩ := mem_iUnion.1 hz
      obtain ⟨m, _, hmax⟩ := Set.exists_max_image {t | z0 ∈ H 0 t} id (hpf 0 z0) ⟨t0, ht0⟩
      refine ⟨m, (hP m).2 ⟨0, z0, hz0, fun t ht hzt => ?_⟩⟩
      exact absurd (show t ≤ m from hmax t hzt) (not_le.2 ht)
    obtain ⟨s0, hs0, hmin⟩ := WellFounded.has_min wellFounded_lt P hPne
    obtain ⟨i1, x, hx, hxesc⟩ := (hP s0).1 hs0
    -- Claim A: every fibre point meets, on every level, some index at least `s0`.
    have hA : ∀ z : X, f z = y → ∀ j : ℕ, ∃ t, s0 ≤ t ∧ z ∈ H j t := by
      intro z hz j
      have hz' : z ∈ ⋃ t, H j t := by rw [hcovH j]; exact mem_univ _
      obtain ⟨t0, ht0⟩ := mem_iUnion.1 hz'
      obtain ⟨m, hm, hmax⟩ := Set.exists_max_image {t | z ∈ H j t} id (hpf j z) ⟨t0, ht0⟩
      by_contra hcon
      push Not at hcon
      have hlt : m < s0 := by
        by_contra h
        exact hcon m (not_lt.1 h) hm
      have hnP : m ∉ P := fun hmP => hmin m hmP hlt
      rw [hP m] at hnP
      have hex : ∃ t, m < t ∧ z ∈ H j t := by
        by_contra hc
        push Not at hc
        exact hnP ⟨j, z, hz, hc⟩
      obtain ⟨t, hmt, hzt⟩ := hex
      exact absurd (show t ≤ m from hmax t hzt) (not_le.2 hmt)
    have hB : ∀ z : X, f z = y → z ∈ H (i1 + 1) s0 := by
      intro z hz
      obtain ⟨t, hst, hzt⟩ := hA z hz (i1 + 1)
      have hw := mem_wSet_iff.1 (hHnext i1 t hzt)
      obtain ⟨t', htt', hxt'⟩ := hw.2 x (hx.trans hz.symm)
      have ht's : t' ≤ s0 := by
        by_contra h
        exact hxesc t' (not_le.1 h) hxt'
      have heq : t = s0 := le_antisymm (htt'.trans ht's) hst
      rw [heq] at hzt
      exact hzt
    exact ⟨s0, i1 + 1, hB⟩
  obtain ⟨W, hW⟩ : ∃ W : S × ℕ → Set Y, ∀ (p : S × ℕ) (y : Y),
      y ∈ W p ↔ ∀ z : X, f z = y → z ∈ H p.2 p.1 :=
    ⟨fun p => {y | ∀ z : X, f z = y → z ∈ H p.2 p.1}, fun p y => Iff.rfl⟩
  have hWeq : ∀ p, W p = (f '' (H p.2 p.1)ᶜ)ᶜ := by
    intro p
    ext y
    rw [hW, mem_compl_iff, mem_image]
    constructor
    · rintro hy ⟨z, hz, hfz⟩
      exact hz (hy z hfz)
    · intro hy z hfz
      by_contra hc
      exact hy ⟨z, hc, hfz⟩
  have hWopen : ∀ p, IsOpen (W p) := by
    intro p
    rw [hWeq p]
    exact (hf.2 _ (hopen p.2 p.1).isClosed_compl).isOpen_compl
  have hWc : IsOpenCover W := by
    refine ⟨Set.eq_univ_of_forall fun y => ?_, hWopen⟩
    obtain ⟨s, n, hsn⟩ := hcover y
    exact mem_iUnion.2 ⟨(s, n), (hW (s, n) y).2 hsn⟩
  refine ⟨W, hWc, ?_, ?_⟩
  · rintro ⟨s, n⟩ y hy
    obtain ⟨z, rfl⟩ := hsurj y
    exact hsub n s ((hW (s, n) (f z)).1 hy z rfl)
  · intro n y
    obtain ⟨z, rfl⟩ := hsurj y
    exact (hpf n z).subset fun s hs => (hW (s, n) (f z)).1 hs z rfl

/-- Engelking 5.3.7 (Worrell's theorem). If a weakly paracompact space admits a closed mapping
onto a Hausdorff space, then the target space is weakly paracompact. -/
theorem isWeaklyParacompact_of_surjective_isClosedMapping {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsWeaklyParacompact X) (hY : T2Space Y)
    (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f) :
    IsWeaklyParacompact Y := by
  classical
  refine ⟨hY, fun S U hU => ?_⟩
  -- A well-ordering of the index set, as in the book.
  let hlo : LinearOrder S := linearOrderOfSTO WellOrderingRel
  have hwf : WellFoundedLT S := ⟨fun a => (WellOrderingRel.isWellOrder (α := S)).wf.apply a⟩
  obtain ⟨W, hWc, hWsub, hWpf⟩ := exists_indexed_refinement hX f hf hsurj U hU
  -- Each second-coordinate slice of `W` is point-finite.
  have hF : ∀ n : ℕ, PointFinite (fun p : ↥({q : S × ℕ | q.2 = n} : Set (S × ℕ)) => W p) := by
    intro n y
    refine Set.Finite.of_finite_image
      (f := fun p : ↥({q : S × ℕ | q.2 = n} : Set (S × ℕ)) => p.1.1)
      ((hWpf n y).subset ?_) ?_
    · rintro _ ⟨p, hp, rfl⟩
      have hp2 : (p : S × ℕ).2 = n := p.2
      have hpn : (((p : S × ℕ).1, n) : S × ℕ) = (p : S × ℕ) := Prod.ext rfl hp2.symm
      show y ∈ W ((p : S × ℕ).1, n)
      rw [hpn]
      exact hp
    · intro p _ q _ hpq
      have hp2 : (p : S × ℕ).2 = n := p.2
      have hq2 : (q : S × ℕ).2 = n := q.2
      exact Subtype.ext (Prod.ext hpq (hp2.trans hq2.symm))
  obtain ⟨T, B, hB, hBref, hBpf⟩ :=
    exists_pointFinite_openRefinement_of_isClosedMapping_surjective_of_isWeaklyParacompact
      hX f hf hsurj W hWc
      ⟨fun n => {q : S × ℕ | q.2 = n}, hF, Set.eq_univ_of_forall fun q => mem_iUnion.2 ⟨q.2, rfl⟩⟩
  refine ⟨T, B, hB, fun t => ?_, hBpf⟩
  obtain ⟨p, hp⟩ := hBref t
  exact ⟨p.1, hp.trans (hWsub p)⟩

end Engelking
