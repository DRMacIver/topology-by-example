import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_11
open Set Topology
namespace Engelking

universe u

section MichaelNagami

variable {X : Type u} [TopologicalSpace X]

/-- The number of indices `s` with `x ∈ U s`. -/
private noncomputable def cntOf {S : Type u} (U : S → Set X) (x : X) : ℕ :=
  {s | x ∈ U s}.ncard

/-- Requirements on a stage-`n` family `V`, indexed by finite sets of indices, over an open set `C`:
the family is discrete and open, its members come from `n`-element index sets, each member lies in
the `U s` for `s` in its index set, and points lying in at most `n` members of `U` are covered by
`C` together with the new members. -/
private abbrev StepSpec {S : Type u} (U : S → Set X) (n : ℕ) (C : Set X) (V : Finset S → Set X) : Prop :=
  DiscreteFamily V ∧ (∀ T, IsOpen (V T)) ∧ (∀ T, ∀ x ∈ V T, T.card = n) ∧
    (∀ T, ∀ s ∈ T, V T ⊆ U s) ∧ (∀ x, cntOf U x ≤ n → x ∈ C ∪ ⋃ T, V T)

/-- One inductive stage of the Michael–Nagami argument. -/
private lemma exists_step {S : Type u} (U : S → Set X) (hU : IsOpenCover U) (hpf : PointFinite U)
    (hc : IsCollectionwiseNormal X) (n : ℕ) (C : Set X) :
    ∃ V : Finset S → Set X, (IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C) → StepSpec U n C V := by
  classical
  by_cases hyp : IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C
  swap
  · exact ⟨fun _ => ∅, fun h => absurd h hyp⟩
  obtain ⟨hC, hprem⟩ := hyp
  obtain ⟨_, hcn⟩ := hc
  let A : Finset S → Set X := fun T =>
    if T.card = n then Cᶜ ∩ ⋂ (s : S) (_ : s ∉ T), (U s)ᶜ else ∅
  have hAmem : ∀ T x, x ∈ A T ↔ T.card = n ∧ x ∉ C ∧ ∀ s, s ∉ T → x ∉ U s := by
    intro T x
    by_cases h : T.card = n
    · simp [A, h]
    · simp [A, h]
  have hAsub : ∀ T, A T ⊆ Cᶜ := fun T x hx => ((hAmem T x).1 hx).2.1
  have hAclosed : ∀ T, IsClosed (A T) := by
    intro T
    by_cases h : T.card = n
    · have : A T = Cᶜ ∩ ⋂ (s : S) (_ : s ∉ T), (U s)ᶜ := by simp [A, h]
      rw [this]
      exact hC.isClosed_compl.inter
        (isClosed_iInter fun s => isClosed_iInter fun _ => (hU.2 s).isClosed_compl)
    · have : A T = ∅ := by simp [A, h]
      rw [this]
      exact isClosed_empty
  have hAdisc : DiscreteFamily A := by
    intro x
    by_cases hxn : cntOf U x < n
    · refine ⟨C, ⟨hC, hprem x hxn⟩, fun T1 h1 T2 _ => ?_⟩
      obtain ⟨y, hyC, hyA⟩ := h1
      exact absurd hyC (hAsub T1 hyA)
    · have hxn' : n ≤ cntOf U x := not_lt.1 hxn
      have hfin := hpf x
      have hcard : n ≤ hfin.toFinset.card := by
        rw [← Set.ncard_eq_toFinset_card _ hfin]; exact hxn'
      obtain ⟨F0, hF0sub, hF0card⟩ := Finset.exists_subset_card_eq hcard
      have hF0x : ∀ s ∈ F0, x ∈ U s := fun s hs => (Set.Finite.mem_toFinset hfin).1 (hF0sub hs)
      have key : ∀ T : Finset S, ((⋂ s ∈ F0, U s) ∩ A T).Nonempty → T = F0 := by
        rintro T ⟨y, hyN, hyA⟩
        obtain ⟨hTcard, _, hyout⟩ := (hAmem T y).1 hyA
        have hsub : F0 ⊆ T := fun s hs => by
          by_contra hsT
          exact hyout s hsT (mem_iInter₂.1 hyN s hs)
        exact (Finset.eq_of_subset_of_card_le hsub (by rw [hTcard, hF0card])).symm
      refine ⟨⋂ s ∈ F0, U s, ⟨isOpen_biInter_finset fun s _ => hU.2 s,
        mem_iInter₂.2 fun s hs => hF0x s hs⟩, fun T1 h1 T2 h2 => ?_⟩
      exact (key T1 h1).trans (key T2 h2).symm
  obtain ⟨G, hGo, hGA, hGd⟩ := hcn (Finset S) A hAclosed hAdisc
  let V : Finset S → Set X := fun T => if T.card = n then G T ∩ ⋂ s ∈ T, U s else ∅
  have hVG : ∀ T, V T ⊆ G T := by
    intro T x hx
    simp only [V] at hx
    split_ifs at hx with h
    · exact hx.1
    · simp at hx
  have hVopen : ∀ T, IsOpen (V T) := by
    intro T
    simp only [V]
    split_ifs with h
    · exact (hGo T).inter (isOpen_biInter_finset fun s _ => (hU.2 s))
    · exact isOpen_empty
  have hVcard : ∀ T, ∀ x ∈ V T, T.card = n := by
    intro T x hx
    simp only [V] at hx
    split_ifs at hx with h
    · exact h
    · simp at hx
  have hVsub : ∀ T, ∀ s ∈ T, V T ⊆ U s := by
    intro T s hs x hx
    simp only [V] at hx
    split_ifs at hx with h
    · exact (mem_iInter₂.1 hx.2) s hs
    · simp at hx
  have hVdisc : DiscreteFamily V := by
    intro x
    obtain ⟨N, hN, hsub⟩ := hGd x
    refine ⟨N, hN, hsub.anti fun T hT => ?_⟩
    obtain ⟨y, hyN, hyV⟩ := hT
    exact ⟨y, hyN, hVG T hyV⟩
  have hcover : ∀ x, cntOf U x ≤ n → x ∈ C ∪ ⋃ T, V T := by
    intro x hx
    by_cases hxC : x ∈ C
    · exact Or.inl hxC
    · right
      have hcnt : cntOf U x = n := by
        by_contra hne
        exact hxC (hprem x (lt_of_le_of_ne hx hne))
      have hfin := hpf x
      have hT0 : hfin.toFinset.card = n := by
        rw [← Set.ncard_eq_toFinset_card _ hfin]; exact hcnt
      have hxA : x ∈ A hfin.toFinset := by
        rw [hAmem]
        exact ⟨hT0, hxC, fun s hs hxs => hs ((Set.Finite.mem_toFinset hfin).2 hxs)⟩
      have hxV : x ∈ V hfin.toFinset := by
        simp only [V]
        simp only [hT0, ↓reduceIte]
        exact ⟨hGA _ hxA, mem_iInter₂.2 fun s hs => (Set.Finite.mem_toFinset hfin).1 hs⟩
      exact mem_iUnion.2 ⟨_, hxV⟩
  exact ⟨V, fun _ => ⟨hVdisc, hVopen, hVcard, hVsub, hcover⟩⟩

/-- The stages: `(stSeq step k).1` is the union of the first `k` stages, and `(stSeq step k).2` is
the family of stage `k`. -/
private def stSeq {S : Type u} (step : ℕ → Set X → Finset S → Set X) :
    ℕ → Set X × (Finset S → Set X)
  | 0 => (∅, fun _ => ∅)
  | n + 1 => ((stSeq step n).1 ∪ ⋃ T, step (n + 1) (stSeq step n).1 T, step (n + 1) (stSeq step n).1)

private lemma stSeq_inv {S : Type u} (U : S → Set X) (hU : IsOpenCover U) (hpf : PointFinite U)
    (step : ℕ → Set X → Finset S → Set X)
    (hstep : ∀ n C, (IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C) → StepSpec U n C (step n C))
    (k : ℕ) :
    IsOpen (stSeq step k).1 ∧ (∀ x, cntOf U x ≤ k → x ∈ (stSeq step k).1) ∧
      (∀ x ∈ (stSeq step k).1, ∃ m T, T.Nonempty ∧ x ∈ (stSeq step m).2 T) := by
  induction k with
  | zero =>
    refine ⟨isOpen_empty, fun x hx => ?_, fun x hx => ?_⟩
    · exfalso
      obtain ⟨s, hs⟩ := mem_iUnion.1 (show x ∈ ⋃ s, U s by rw [hU.1]; trivial)
      have hpos : 0 < cntOf U x := (Set.ncard_pos (hpf x)).2 ⟨s, hs⟩
      omega
    · simp [stSeq] at hx
  | succ k ih =>
    obtain ⟨hCo, hJ, hK⟩ := ih
    have hprem : ∀ x, cntOf U x < k + 1 → x ∈ (stSeq step k).1 :=
      fun x hx => hJ x (Nat.lt_succ_iff.mp hx)
    obtain ⟨_, hVo, hVcard, _, hcov⟩ := hstep (k + 1) _ ⟨hCo, hprem⟩
    refine ⟨?_, ?_, ?_⟩
    · exact hCo.union (isOpen_iUnion fun T => hVo T)
    · intro x hx
      exact hcov x hx
    · intro x hx
      change x ∈ (stSeq step k).1 ∪ ⋃ T, step (k + 1) (stSeq step k).1 T at hx
      rcases hx with hx | hx
      · obtain ⟨m, T, hT, hm⟩ := hK x hx
        exact ⟨m, T, hT, hm⟩
      · obtain ⟨T, hT⟩ := mem_iUnion.1 hx
        refine ⟨k + 1, T, Finset.card_pos.1 ?_, hT⟩
        rw [hVcard T x hT]
        omega

private lemma stSeq_fam {S : Type u} (U : S → Set X) (hU : IsOpenCover U) (hpf : PointFinite U)
    (step : ℕ → Set X → Finset S → Set X)
    (hstep : ∀ n C, (IsOpen C ∧ ∀ x, cntOf U x < n → x ∈ C) → StepSpec U n C (step n C))
    (m : ℕ) :
    DiscreteFamily (stSeq step m).2 ∧ (∀ T, IsOpen ((stSeq step m).2 T)) ∧
      (∀ T, ∀ s ∈ T, (stSeq step m).2 T ⊆ U s) := by
  cases m with
  | zero =>
    refine ⟨?_, fun T => ?_, fun T s _ => ?_⟩
    · intro x
      refine ⟨univ, ⟨isOpen_univ, mem_univ x⟩, fun T1 h1 => ?_⟩
      obtain ⟨y, _, hy⟩ := h1
      simp [stSeq] at hy
    · simp [stSeq]
    · simp [stSeq]
  | succ k =>
    obtain ⟨hCo, hJ, _⟩ := stSeq_inv U hU hpf step hstep k
    have hprem : ∀ x, cntOf U x < k + 1 → x ∈ (stSeq step k).1 :=
      fun x hx => hJ x (Nat.lt_succ_iff.mp hx)
    obtain ⟨hdisc, hVo, _, hVsub, _⟩ := hstep (k + 1) _ ⟨hCo, hprem⟩
    exact ⟨hdisc, hVo, hVsub⟩

private lemma exists_sigma_refinement {S : Type u} (U : S → Set X) (hU : IsOpenCover U)
    (hpf : PointFinite U) (hc : IsCollectionwiseNormal X) :
    ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsRefinement B U ∧
      IsSigmaLocallyFiniteFamily B := by
  choose step hstep using exists_step U hU hpf hc
  have hfam := fun m => stSeq_fam U hU hpf step hstep m
  refine ⟨{p : ℕ × Finset S // p.2.Nonempty}, fun p => (stSeq step p.1.1).2 p.1.2, ?_, ?_, ?_⟩
  · unfold IsOpenCover IsCover
    refine ⟨?_, fun p => (hfam p.1.1).2.1 p.1.2⟩
    apply eq_univ_of_forall
    intro x
    obtain ⟨_, hJ, hK⟩ := stSeq_inv U hU hpf step hstep (cntOf U x)
    obtain ⟨m, T, hT, hx⟩ := hK x (hJ x le_rfl)
    exact mem_iUnion.2 ⟨⟨(m, T), hT⟩, hx⟩
  · unfold IsRefinement
    intro p
    obtain ⟨s, hs⟩ := p.2
    exact ⟨s, (hfam p.1.1).2.2 p.1.2 s hs⟩
  · unfold IsSigmaLocallyFiniteFamily
    refine ⟨fun n => {p | p.1.1 = n}, fun n => ?_, fun p => ⟨p.1.1, rfl⟩⟩
    have hlf : LocallyFinite (stSeq step n).2 := locallyFiniteFamily_iff.1 (hfam n).1.locallyFinite
    have hinj : Function.Injective
        (fun s : ↥({p : {p : ℕ × Finset S // p.2.Nonempty} | p.1.1 = n}) => s.1.1.2) := by
      intro s t hst
      apply Subtype.ext
      apply Subtype.ext
      have hs : s.1.1.1 = n := s.2
      have ht : t.1.1.1 = n := t.2
      exact Prod.ext (by omega) hst
    rw [locallyFiniteFamily_iff]
    convert hlf.comp_injective hinj using 1
    funext s
    have h1 : s.1.1.1 = n := s.2
    show (stSeq step s.1.1.1).2 s.1.1.2 = (stSeq step n).2 s.1.1.2
    rw [h1]

end MichaelNagami

/-- Engelking 5.3.3 (Michael-Nagami theorem). A weakly paracompact collectionwise normal space is
paracompact. The hypotheses and conclusion use the glossary notions `IsWeaklyParacompact`,
`IsCollectionwiseNormal` and `IsParacompact`. -/
theorem isParacompact_of_isWeaklyParacompact_of_isCollectionwiseNormal {X : Type u}
    [TopologicalSpace X] (hw : IsWeaklyParacompact X) (hc : IsCollectionwiseNormal X) :
    IsParacompact X := by
  obtain ⟨hT2, hpf⟩ := hw
  obtain ⟨hT1, hcn⟩ := hc
  have hc' : IsCollectionwiseNormal X := ⟨hT1, hcn⟩
  have hnorm : NormalSpace X := by
    refine ⟨fun s t hs ht hd => ?_⟩
    let F : ULift.{u} Bool → Set X := fun b => cond b.down s t
    have hFc : ∀ b, IsClosed (F b) := by
      rintro ⟨b⟩
      cases b
      · exact ht
      · exact hs
    have hF_sub : ∀ b : ULift.{u} Bool, ∀ y ∈ F b, y ∈ s ∪ t := by
      rintro ⟨b⟩ y hy
      cases b
      · exact Or.inr hy
      · exact Or.inl hy
    have hFd : DiscreteFamily F := by
      intro x
      by_cases hxs : x ∈ s
      · have hxt : x ∉ t := Set.disjoint_left.1 hd hxs
        refine ⟨tᶜ, ⟨ht.isOpen_compl, hxt⟩, fun b1 h1 b2 h2 => ?_⟩
        have hb : ∀ b : ULift.{u} Bool, (tᶜ ∩ F b).Nonempty → b = ⟨true⟩ := by
          rintro ⟨b⟩ ⟨y, hyt, hyF⟩
          cases b
          · exact absurd hyF (show y ∉ t from hyt)
          · rfl
        exact (hb b1 h1).trans (hb b2 h2).symm
      by_cases hxt : x ∈ t
      · refine ⟨sᶜ, ⟨hs.isOpen_compl, Set.disjoint_right.1 hd hxt⟩, fun b1 h1 b2 h2 => ?_⟩
        have hb : ∀ b : ULift.{u} Bool, (sᶜ ∩ F b).Nonempty → b = ⟨false⟩ := by
          rintro ⟨b⟩ ⟨y, hys, hyF⟩
          cases b
          · rfl
          · exact absurd hyF (show y ∉ s from hys)
        exact (hb b1 h1).trans (hb b2 h2).symm
      · refine ⟨(s ∪ t)ᶜ, ⟨(hs.union ht).isOpen_compl, fun h => h.elim hxs hxt⟩,
          fun b1 h1 b2 _ => ?_⟩
        obtain ⟨y, hy1, hy2⟩ := h1
        exact absurd (hF_sub b1 y hy2) (show y ∉ s ∪ t from hy1)
    obtain ⟨V, hVo, hFV, hVd⟩ := hcn (ULift.{u} Bool) F hFc hFd
    have hdisj : Disjoint (V ⟨true⟩) (V ⟨false⟩) := by
      rw [Set.disjoint_left]
      intro y hy1 hy2
      obtain ⟨N, ⟨_, hyN⟩, hsub⟩ := hVd y
      have h1 : (N ∩ V ⟨true⟩).Nonempty := ⟨y, hyN, hy1⟩
      have h2 : (N ∩ V ⟨false⟩).Nonempty := ⟨y, hyN, hy2⟩
      have h := hsub h1 h2
      simp at h
    unfold SeparatedNhds
    exact ⟨V ⟨true⟩, V ⟨false⟩, hVo _, hVo _, hFV ⟨true⟩, hFV ⟨false⟩, hdisj⟩
  have := hT1
  have := hnorm
  have : T4Space X := ⟨⟩
  have hX : IsRegularSpace X := isRegularSpace_iff_t3Space.2 inferInstance
  have hTFAE := tfae_paracompact_iff_openSigmaLocallyFinite_iff_locallyFinite_iff_closedLocallyFinite hX
  have h2 : ∀ (S : Type u) (A : S → Set X), IsOpenCover A → ∃ (T : Type u) (B : T → Set X),
      IsOpenCover B ∧ IsRefinement B A ∧ IsSigmaLocallyFiniteFamily B := by
    intro S A hA
    obtain ⟨T0, B0, hB0, hR0, hpf0⟩ := hpf S A hA
    obtain ⟨T, B, hB, hR, hσ⟩ := exists_sigma_refinement B0 hB0 hpf0 hc'
    refine ⟨T, B, hB, ?_, hσ⟩
    intro t
    obtain ⟨t0, ht0⟩ := hR t
    obtain ⟨s, hs⟩ := hR0 t0
    exact ⟨s, ht0.trans hs⟩
  exact (hTFAE.out 1 2).mpr h2

end Engelking
