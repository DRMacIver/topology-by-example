import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

open scoped Classical

section Helpers

variable {S : Type u}

/-- Basic cylinder determined by a finite set of coordinates and their prescribed values. -/
private def cylSet (p : Finset S × (S → ℕ)) : Set (S → ℕ) := {x | ∀ s ∈ p.1, x s = p.2 s}

private lemma isOpen_cylSet (p : Finset S × (S → ℕ)) : IsOpen (cylSet p) := by
  have h : cylSet p = ⋂ s ∈ p.1, (fun x : S → ℕ => x s) ⁻¹' {p.2 s} := by
    ext x
    simp [cylSet]
  rw [h]
  exact isOpen_biInter_finset fun s _ => (isOpen_discrete _).preimage (continuous_apply s)

private lemma exists_cylSet_subset {W : Set (S → ℕ)} (hW : IsOpen W) {x : S → ℕ} (hx : x ∈ W) :
    ∃ p : Finset S × (S → ℕ), x ∈ cylSet p ∧ cylSet p ⊆ W := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hW x hx
  refine ⟨(I, x), fun s _ => rfl, fun y hy => hsub ?_⟩
  intro i hi
  have hi' : i ∈ I := hi
  have hyi : y i = x i := hy i hi'
  rw [hyi]
  exact (hu i hi').2

/-- Zorn: a maximal family of pairwise `E`-related elements of `T`. -/
private lemma exists_maximal_family {α : Type u} (T : Set α) (E : α → α → Prop)
    (hE : ∀ p q, E p q → E q p) :
    ∃ M ⊆ T, (∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q) ∧ ∀ p ∈ T, p ∉ M → ∃ q ∈ M, ¬ E p q := by
  obtain ⟨m, _, hmS, hmax⟩ := zorn_subset_nonempty
    {M : Set α | M ⊆ T ∧ ∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q}
    (fun c hcS hc _ => by
      refine ⟨⋃₀ c, ?_, fun A hA => Set.subset_sUnion_of_mem hA⟩
      refine ⟨Set.sUnion_subset fun A hA => (hcS hA).1, ?_⟩
      intro p hp q hq hpq
      obtain ⟨A, hA, hpA⟩ := hp
      obtain ⟨B, hB, hqB⟩ := hq
      rcases hc.total hA hB with h | h
      · exact (hcS hB).2 p (h hpA) q hqB hpq
      · exact (hcS hA).2 p hpA q (h hqB) hpq)
    ∅ ⟨Set.empty_subset _, by simp⟩
  refine ⟨m, hmS.1, hmS.2, ?_⟩
  intro p hpT hpm
  by_contra hcon
  push Not at hcon
  have hins : insert p m ∈ {M : Set α | M ⊆ T ∧ ∀ p ∈ M, ∀ q ∈ M, p ≠ q → E p q} := by
    refine ⟨Set.insert_subset_iff.2 ⟨hpT, hmS.1⟩, ?_⟩
    intro x hx y hy hxy
    rcases Set.mem_insert_iff.1 hx with hx | hx <;> rcases Set.mem_insert_iff.1 hy with hy | hy
    · exact absurd (hx.trans hy.symm) hxy
    · rw [hx]; exact hcon y hy
    · rw [hy]; exact hE _ _ (hcon x hx)
    · exact hmS.2 x hx y hy hxy
  have := hmax hins (Set.subset_insert p m)
  exact hpm (this (Set.mem_insert p m))

/-- Erase the coordinate `s` from the domain of a cylinder. -/
private noncomputable def eraseCyl (s : S) (p : Finset S × (S → ℕ)) : Finset S × (S → ℕ) := (p.1.erase s, p.2)

/-- Delta-system style core: a large subfamily of cylinders with equal domain sizes has a common
root `R` on which all members take the same values, and distinct members meet exactly in `R`. -/
private lemma delta_core : ∀ n : ℕ, ∀ 𝓕 : Set (Finset S × (S → ℕ)), (∀ p ∈ 𝓕, p.1.card = n) →
    ¬ 𝓕.Countable → ∃ R : Finset S, ∃ r : S → ℕ, ∃ 𝓖 ⊆ 𝓕, ¬ 𝓖.Countable ∧
      (∀ p ∈ 𝓖, R ⊆ p.1 ∧ ∀ t ∈ R, p.2 t = r t) ∧
      (∀ p ∈ 𝓖, ∀ q ∈ 𝓖, p ≠ q → p.1 ∩ q.1 = R) := by
  intro n
  induction n with
  | zero =>
    intro 𝓕 hcard hunc
    have h0 : ∀ p ∈ 𝓕, p.1 = ∅ := fun p hp => Finset.card_eq_zero.1 (hcard p hp)
    refine ⟨∅, fun _ => 0, 𝓕, subset_rfl, hunc, fun p hp => by simp [h0 p hp],
      fun p hp q hq _ => by simp [h0 p hp, h0 q hq]⟩
  | succ n ih =>
    intro 𝓕 hcard hunc
    by_cases hA : ∃ s j, ¬ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}.Countable
    · obtain ⟨s, j, hsj⟩ := hA
      have hginj : Set.InjOn (eraseCyl s) {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} := by
        rintro p ⟨_, hp1, hp2⟩ q ⟨_, hq1, hq2⟩ hpq
        have h1 : p.1.erase s = q.1.erase s := by
          have := congrArg Prod.fst hpq
          simpa [eraseCyl] using this
        have h2 : p.2 = q.2 := by
          have := congrArg Prod.snd hpq
          simpa [eraseCyl] using this
        have h3 : p.1 = q.1 := by
          calc p.1 = insert s (p.1.erase s) := (Finset.insert_erase hp1).symm
            _ = insert s (q.1.erase s) := by rw [h1]
            _ = q.1 := Finset.insert_erase hq1
        exact Prod.ext h3 h2
      have hGu : ¬ (eraseCyl s '' {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}).Countable :=
        fun h => hsj (Set.countable_of_injective_of_countable_image hginj h)
      have hcard' : ∀ p' ∈ eraseCyl s '' {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j}, p'.1.card = n := by
        rintro _ ⟨p, ⟨hp𝓕, hp1, _⟩, rfl⟩
        simp only [eraseCyl]
        rw [Finset.card_erase_of_mem hp1, hcard p hp𝓕]
        simp
      obtain ⟨R', r', 𝓖', h𝓖'sub, hu', hval', hint'⟩ := ih _ hcard' hGu
      refine ⟨insert s R', Function.update r' s j,
        {p | p ∈ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} ∧ eraseCyl s p ∈ 𝓖'},
        fun p hp => hp.1.1, ?_, ?_, ?_⟩
      · intro hc
        apply hu'
        have hsub : 𝓖' ⊆ eraseCyl s '' {p | p ∈ {p ∈ 𝓕 | s ∈ p.1 ∧ p.2 s = j} ∧ eraseCyl s p ∈ 𝓖'} := by
          intro x hx
          obtain ⟨p, hpF, rfl⟩ := h𝓖'sub hx
          exact ⟨p, ⟨hpF, hx⟩, rfl⟩
        exact Set.Countable.mono hsub (hc.image _)
      · intro p hp
        obtain ⟨hpF, hgp⟩ := hp
        obtain ⟨_, hp1, hp2⟩ := hpF
        obtain ⟨hR, hv⟩ := hval' _ hgp
        refine ⟨Finset.insert_subset_iff.2 ⟨hp1, fun t ht => Finset.mem_of_mem_erase (hR ht)⟩, ?_⟩
        intro t ht
        rcases Finset.mem_insert.1 ht with rfl | ht'
        · rw [Function.update_self]; exact hp2
        · have hts : t ≠ s := Finset.ne_of_mem_erase (hR ht')
          rw [Function.update_of_ne hts]
          exact hv t ht'
      · intro p hp q hq hpq
        obtain ⟨hpF, hgp⟩ := hp
        obtain ⟨hqF, hgq⟩ := hq
        obtain ⟨hp𝓕, hp1, hp2⟩ := hpF
        obtain ⟨hq𝓕, hq1, hq2⟩ := hqF
        have hne : eraseCyl s p ≠ eraseCyl s q := fun h =>
          hpq (hginj ⟨hp𝓕, hp1, hp2⟩ ⟨hq𝓕, hq1, hq2⟩ h)
        have hI := hint' _ hgp _ hgq hne
        ext t
        simp only [Finset.mem_inter, Finset.mem_insert]
        constructor
        · rintro ⟨h1, h2⟩
          by_cases hts : t = s
          · exact Or.inl hts
          · right
            have hmem : t ∈ (eraseCyl s p).1 ∩ (eraseCyl s q).1 := by
              simp only [eraseCyl, Finset.mem_inter, Finset.mem_erase]
              exact ⟨⟨hts, h1⟩, ⟨hts, h2⟩⟩
            rw [hI] at hmem
            exact hmem
        · rintro (rfl | ht)
          · exact ⟨hp1, hq1⟩
          · exact ⟨Finset.mem_of_mem_erase ((hval' _ hgp).1 ht),
              Finset.mem_of_mem_erase ((hval' _ hgq).1 ht)⟩
    · push Not at hA
      have hfib : ∀ s, {p ∈ 𝓕 | s ∈ p.1}.Countable := by
        intro s
        refine Set.Countable.mono ?_ (Set.countable_iUnion fun j => hA s j)
        intro p hp
        exact Set.mem_iUnion.2 ⟨p.2 s, hp.1, hp.2, rfl⟩
      obtain ⟨M, hMT, hMpair, hMmax⟩ := exists_maximal_family 𝓕
        (fun p q : Finset S × (S → ℕ) => p.1 ∩ q.1 = ∅)
        (fun p q (h : p.1 ∩ q.1 = ∅) => show q.1 ∩ p.1 = ∅ by rw [Finset.inter_comm]; exact h)
      have hMu : ¬ M.Countable := by
        intro hMc
        apply hunc
        have hP : (⋃ q ∈ M, (q.1 : Set S)).Countable :=
          hMc.biUnion fun q _ => q.1.finite_toSet.countable
        refine Set.Countable.mono ?_ (hP.biUnion fun s _ => hfib s)
        intro p hp
        by_cases hpM : p ∈ M
        · obtain ⟨s, hs1⟩ := Finset.card_pos.1 (by rw [hcard p hp]; exact Nat.succ_pos n)
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_iUnion₂.2 ⟨p, hpM, hs1⟩, hp, hs1⟩
        · obtain ⟨q, hqM, hne⟩ := hMmax p hp hpM
          obtain ⟨s, hs⟩ := Finset.nonempty_iff_ne_empty.2 hne
          obtain ⟨hs1, hs2⟩ := Finset.mem_inter.1 hs
          exact Set.mem_iUnion₂.2 ⟨s, Set.mem_iUnion₂.2 ⟨q, hqM, hs2⟩, hp, hs1⟩
      exact ⟨∅, fun _ => 0, M, hMT, hMu, fun p _ => by simp,
        fun p hp q hq hpq => hMpair p hp q hq hpq⟩

/-- Countable chain condition for disjoint cylinders in a product of countable discrete spaces. -/
private lemma countable_of_disjoint_cyl (𝓕 : Set (Finset S × (S → ℕ)))
    (h : ∀ p ∈ 𝓕, ∀ q ∈ 𝓕, p ≠ q → Disjoint (cylSet p) (cylSet q)) : 𝓕.Countable := by
  by_contra hunc
  have hex : ∃ n : ℕ, ¬ {p ∈ 𝓕 | p.1.card = n}.Countable := by
    by_contra hall
    push Not at hall
    apply hunc
    refine Set.Countable.mono ?_ (Set.countable_iUnion fun n => hall n)
    intro p hp
    exact Set.mem_iUnion.2 ⟨p.1.card, hp, rfl⟩
  obtain ⟨n, hn⟩ := hex
  obtain ⟨R, r, 𝓖, h𝓖sub, hu, hval, hint⟩ :=
    delta_core n {p ∈ 𝓕 | p.1.card = n} (fun p hp => hp.2) hn
  have hnt : ¬ 𝓖.Subsingleton := fun hs => hu hs.countable
  obtain ⟨p, hp, q, hq, hpq⟩ := Set.not_subsingleton_iff.1 hnt
  have hpF := (h𝓖sub hp).1
  have hqF := (h𝓖sub hq).1
  have hIpq := hint p hp q hq hpq
  have hxp : (fun s => if s ∈ p.1 then p.2 s else q.2 s) ∈ cylSet p := by
    intro s hs
    simp [hs]
  have hxq : (fun s => if s ∈ p.1 then p.2 s else q.2 s) ∈ cylSet q := by
    intro s hs
    by_cases h1 : s ∈ p.1
    · have hsR : s ∈ R := by
        rw [← hIpq]
        exact Finset.mem_inter.2 ⟨h1, hs⟩
      simp only [h1, ↓reduceIte]
      exact (((hval p hp).2 s hsR).trans ((hval q hq).2 s hsR).symm)
    · simp only [h1, ↓reduceIte]
  exact Set.disjoint_left.1 (h p hpF q hqF hpq) hxp hxq

/-- Saturation: for an open set `O`, a countable set `C` of coordinates such that any `y` agreeing
with a point `x ∈ O` on `C` lies in the closure of `O`. -/
private lemma exists_countable_saturate {O : Set (S → ℕ)} (hO : IsOpen O) :
    ∃ C : Set S, C.Countable ∧ ∀ x y : S → ℕ, (∀ s ∈ C, x s = y s) → x ∈ O → y ∈ closure O := by
  obtain ⟨M, hMT, hMpair, hMmax⟩ := exists_maximal_family
    {p : Finset S × (S → ℕ) | cylSet p ⊆ O} (fun p q => Disjoint (cylSet p) (cylSet q))
    (fun p q h => h.symm)
  have hMc : M.Countable := countable_of_disjoint_cyl M (fun p hp q hq hpq => hMpair p hp q hq hpq)
  have hUO : (⋃ q ∈ M, cylSet q) ⊆ O := Set.iUnion₂_subset fun q hq => hMT hq
  have hA : ∀ x ∈ O, x ∈ closure (⋃ q ∈ M, cylSet q) := by
    intro x hx
    rw [mem_closure_iff]
    intro o ho hxo
    obtain ⟨p0, hxp0, hp0sub⟩ := exists_cylSet_subset (ho.inter hO) ⟨hxo, hx⟩
    have hT : p0 ∈ {p : Finset S × (S → ℕ) | cylSet p ⊆ O} := fun z hz => (hp0sub hz).2
    obtain ⟨q, hqM, hnd⟩ : ∃ q ∈ M, ¬ Disjoint (cylSet p0) (cylSet q) := by
      by_cases hp0M : p0 ∈ M
      · exact ⟨p0, hp0M, Set.not_disjoint_iff.2 ⟨x, hxp0, hxp0⟩⟩
      · exact hMmax p0 hT hp0M
    obtain ⟨z, hz0, hzq⟩ := Set.not_disjoint_iff.1 hnd
    exact ⟨z, (hp0sub hz0).1, Set.mem_iUnion₂.2 ⟨q, hqM, hzq⟩⟩
  have hB : ∀ x y : S → ℕ, (∀ s ∈ ⋃ q ∈ M, (q.1 : Set S), x s = y s) →
      x ∈ closure (⋃ q ∈ M, cylSet q) → y ∈ closure (⋃ q ∈ M, cylSet q) := by
    intro x y hxy hx
    rw [mem_closure_iff] at hx ⊢
    intro o ho hyo
    obtain ⟨p, hyp, hpo⟩ := exists_cylSet_subset ho hyo
    obtain ⟨z, hzx, hzU⟩ := hx (cylSet (p.1, x)) (isOpen_cylSet _) (fun s _ => rfl)
    obtain ⟨q, hqM, hzq⟩ := Set.mem_iUnion₂.1 hzU
    have hwq : (fun s => if s ∈ p.1 then y s else z s) ∈ cylSet q := by
      intro s hs
      have hsC : s ∈ ⋃ q ∈ M, (q.1 : Set S) := Set.mem_iUnion₂.2 ⟨q, hqM, hs⟩
      by_cases h1 : s ∈ p.1
      · simp only [h1, ↓reduceIte]
        calc y s = x s := (hxy s hsC).symm
          _ = z s := (hzx s h1).symm
          _ = q.2 s := hzq s hs
      · simp only [h1, ↓reduceIte]
        exact hzq s hs
    have hwp : (fun s => if s ∈ p.1 then y s else z s) ∈ cylSet p := by
      intro s hs
      simp only [hs, ↓reduceIte]
      exact hyp s hs
    exact ⟨_, hpo hwp, Set.mem_iUnion₂.2 ⟨q, hqM, hwq⟩⟩
  refine ⟨⋃ q ∈ M, (q.1 : Set S), hMc.biUnion fun q _ => q.1.finite_toSet.countable, ?_⟩
  intro x y hxy hxO
  exact closure_mono hUO (hB x y hxy (hA x hxO))

/-- Countable dependence: a continuous real function on `S → ℕ` depends on countably many
coordinates. -/
private lemma exists_countable_dep (f : (S → ℕ) → ℝ) (hf : Continuous f) :
    ∃ C : Set S, C.Countable ∧ ∀ x y : S → ℕ, (∀ s ∈ C, x s = y s) → f x = f y := by
  have hsat : ∀ ab : ℚ × ℚ, ∃ C : Set S, C.Countable ∧ ∀ x y : S → ℕ, (∀ s ∈ C, x s = y s) →
      x ∈ f ⁻¹' Ioo (ab.1 : ℝ) (ab.2 : ℝ) → y ∈ closure (f ⁻¹' Ioo (ab.1 : ℝ) (ab.2 : ℝ)) :=
    fun ab => exists_countable_saturate (isOpen_Ioo.preimage hf)
  choose C hCc hCsat using hsat
  refine ⟨⋃ ab, C ab, Set.countable_iUnion hCc, ?_⟩
  have key : ∀ x y : S → ℕ, (∀ s ∈ ⋃ ab, C ab, x s = y s) → f y < f x → False := by
    intro x y hxy hlt
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn hlt
    obtain ⟨b, hb1, _⟩ := exists_rat_btwn (lt_add_one (f x))
    have hyc := hCsat (a, b) x y (fun s hs => hxy s (Set.mem_iUnion.2 ⟨(a, b), hs⟩))
      (show f x ∈ Ioo (a : ℝ) (b : ℝ) from ⟨ha2, hb1⟩)
    have hsub : closure (f ⁻¹' Ioo (a : ℝ) (b : ℝ)) ⊆ f ⁻¹' Icc (a : ℝ) (b : ℝ) :=
      closure_minimal (fun z hz => ⟨hz.1.le, hz.2.le⟩) (isClosed_Icc.preimage hf)
    have h2 : (a : ℝ) ≤ f y := (hsub hyc).1
    linarith
  intro x y hxy
  apply le_antisymm
  · exact le_of_not_gt fun h => key x y hxy h
  · exact le_of_not_gt fun h => key y x (fun s hs => (hxy s hs).symm) h


/-- Points of `S → ℕ` in which every value `j ≠ c` is taken at most once. -/
private def Aset (S : Type u) (c : ℕ) : Set (S → ℕ) :=
  {x | ∀ j, j ≠ c → ∀ s t, x s = j → x t = j → s = t}

private lemma isClosed_Aset (S : Type u) (c : ℕ) : IsClosed (Aset S c) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hx' : ∃ j, j ≠ c ∧ ∃ s t, x s = j ∧ x t = j ∧ s ≠ t := by
    have := hx
    simp only [Aset, Set.mem_compl_iff, Set.mem_ofPred_eq, not_forall] at this
    obtain ⟨j, hj, s, t, h1, h2, h3⟩ := this
    exact ⟨j, hj, s, t, h1, h2, h3⟩
  obtain ⟨j, hjc, s, t, hxs, hxt, hst⟩ := hx'
  refine ⟨(fun y : S → ℕ => y s) ⁻¹' {j} ∩ (fun y : S → ℕ => y t) ⁻¹' {j}, ?_, ?_, ?_⟩
  · intro y hy
    obtain ⟨hy1, hy2⟩ := hy
    intro hyA
    exact hst (hyA j hjc s t hy1 hy2)
  · exact ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply s)).inter
      ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply t))
  · exact ⟨hxs, hxt⟩

/-- A point of the form "values `e + 3` on `C`, value `c` elsewhere" lies in `Aset S c`. -/
private lemma mem_Aset_vfun (C : Set S) (e : C → ℕ) (he : Function.Injective e) (c : ℕ) :
    (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else c) ∈ Aset S c := by
  intro j hj s t hs ht
  have hsC : s ∈ C := by
    by_contra h
    simp only [h, ↓reduceDIte] at hs
    exact hj (hs.symm)
  have htC : t ∈ C := by
    by_contra h
    simp only [h, ↓reduceDIte] at ht
    exact hj (ht.symm)
  simp only [hsC, ↓reduceDIte] at hs
  simp only [htC, ↓reduceDIte] at ht
  have h1 : e ⟨s, hsC⟩ = e ⟨t, htC⟩ := by omega
  exact congrArg Subtype.val (he h1)

end Helpers

/-- Engelking 2.3.E.(a) (Stone). The power `ℕ^{ℵ₁}` of the discrete natural numbers, indexed by a
set of cardinality `ℵ₁`, is not a normal space. -/
theorem not_isNormalSpace_power_nat_aleph_one :
    ¬ IsNormalSpace (Power ℕ (Cardinal.aleph 1)) := by
  intro hN
  have hS : ¬ Countable (Cardinal.aleph 1).out := by
    intro hc
    have h := Cardinal.mk_le_aleph0_iff.2 hc
    rw [Cardinal.mk_out] at h
    exact (not_le.2 Cardinal.aleph0_lt_aleph_one) h
  rw [isNormalSpace_iff] at hN
  obtain ⟨_, hN⟩ := hN
  have hdisj : Disjoint (Aset (Cardinal.aleph 1).out 1) (Aset (Cardinal.aleph 1).out 2) := by
    refine Set.disjoint_left.2 fun x h1 h2 => ?_
    have h1' : ∀ j, j ≠ 1 → ∀ s t, x s = j → x t = j → s = t := h1
    have h2' : ∀ j, j ≠ 2 → ∀ s t, x s = j → x t = j → s = t := h2
    have hinj : Function.Injective x := by
      intro s t hst
      by_cases hj : x s = 1
      · exact h2' (x s) (by rw [hj]; norm_num) s t rfl hst.symm
      · exact h1' (x s) hj s t rfl hst.symm
    exact hS (Function.Injective.countable hinj)
  have hA1 := isClosed_Aset (Cardinal.aleph 1).out 1
  have hA2 := isClosed_Aset (Cardinal.aleph 1).out 2
  obtain ⟨f, hf1, hf2, -⟩ := exists_continuous_zero_one_of_isClosed hA1 hA2 hdisj
  obtain ⟨C, hCc, hCdep⟩ := exists_countable_dep (⇑f) f.continuous
  have : Countable C := hCc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  have hv1 := mem_Aset_vfun C e he 1
  have hv2 := mem_Aset_vfun C e he 2
  have e1 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 1) = 0 := by
    simpa using hf1 hv1
  have e2 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 2) = 1 := by
    simpa using hf2 hv2
  have hagree : ∀ s ∈ C, (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (1 : ℕ)) s =
      (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (2 : ℕ)) s := by
    intro s hs
    simp [hs]
  have hcontra := hCdep _ _ hagree
  rw [e1, e2] at hcontra
  norm_num at hcontra

/-- The argument of part (a) for an arbitrary uncountable index set `S`: `ℕ^S` is not normal. -/
private lemma not_isNormalSpace_nat_pi {S : Type u} (hS : ¬ Countable S) :
    ¬ IsNormalSpace (S → ℕ) := by
  intro hN
  have hdisj : Disjoint (Aset S 1) (Aset S 2) := by
    refine Set.disjoint_left.2 fun x h1 h2 => ?_
    have h1' : ∀ j, j ≠ 1 → ∀ s t, x s = j → x t = j → s = t := h1
    have h2' : ∀ j, j ≠ 2 → ∀ s t, x s = j → x t = j → s = t := h2
    have hinj : Function.Injective x := by
      intro s t hst
      by_cases hj : x s = 1
      · exact h2' (x s) (by rw [hj]; norm_num) s t rfl hst.symm
      · exact h1' (x s) hj s t rfl hst.symm
    exact hS (Function.Injective.countable hinj)
  rw [isNormalSpace_iff] at hN
  obtain ⟨_, hN⟩ := hN
  have hA1 := isClosed_Aset S 1
  have hA2 := isClosed_Aset S 2
  obtain ⟨f, hf1, hf2, -⟩ := exists_continuous_zero_one_of_isClosed hA1 hA2 hdisj
  obtain ⟨C, hCc, hCdep⟩ := exists_countable_dep (⇑f) f.continuous
  have : Countable C := hCc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  have hv1 := mem_Aset_vfun C e he 1
  have hv2 := mem_Aset_vfun C e he 2
  have e1 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 1) = 0 := by
    simpa using hf1 hv1
  have e2 : f (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else 2) = 1 := by
    simpa using hf2 hv2
  have hagree : ∀ s ∈ C, (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (1 : ℕ)) s =
      (fun s => if h : s ∈ C then e ⟨s, h⟩ + 3 else (2 : ℕ)) s := by
    intro s hs
    simp [hs]
  have hcontra := hCdep _ _ hagree
  rw [e1, e2] at hcontra
  norm_num at hcontra

/-- Engelking 2.3.E.(b) (Pospíšil). A Cartesian product indexed by an uncountable set, of spaces
that each have more than one point, is not hereditarily normal. -/
theorem not_isHereditarilyNormal_pi_of_not_countable {S : Type u} (hS : ¬ Countable S)
    {X : S → Type u} [∀ s, TopologicalSpace (X s)] (hX : ∀ s, 1 < Cardinal.mk (X s)) :
    ¬ IsHereditarilyNormal (∀ s, X s) := by
  intro hH
  have hall : ∀ M : Set (∀ s, X s), IsNormalSpace M := isHereditarilyNormal_iff.1 hH
  -- every subspace is T1, so the product is T1, and so is each factor
  have hprod : T1Space (∀ s, X s) := by
    have : T1Space (Set.univ : Set (∀ s, X s)) := (isNormalSpace_iff.1 (hall Set.univ)).1
    exact (Homeomorph.Set.univ (∀ s, X s)).t1Space
  have hne : ∀ s, Nontrivial (X s) := fun s => Cardinal.one_lt_iff_nontrivial.1 (hX s)
  have := hne
  have hT1 : ∀ s, T1Space (X s) := by
    intro s
    have := hprod
    let c : ∀ t, X t := fun t => Classical.arbitrary (X t)
    refine ⟨fun y => ?_⟩
    have hcont : Continuous (fun z : X s => Function.update c s z) :=
      continuous_const.update s continuous_id
    have hpre : (fun z : X s => Function.update c s z) ⁻¹' {Function.update c s y} = {y} := by
      ext z
      simp only [Set.mem_preimage, Set.mem_singleton_iff]
      exact (Function.update_injective c s).eq_iff
    rw [← hpre]
    exact isClosed_singleton.preimage hcont
  have := hT1
  choose a b hab using fun s => exists_pair_ne (X s)
  -- a bijection between the index set and its product with ℕ
  have hS0 : Cardinal.aleph0 ≤ Cardinal.mk S := by
    by_contra h
    push Not at h
    exact hS (Cardinal.mk_le_aleph0_iff.1 h.le)
  have hSe : Nonempty (S ≃ S × ℕ) := by
    rw [← Cardinal.eq, Cardinal.mk_prod]
    simp only [Cardinal.lift_uzero, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact (Cardinal.mul_eq_left hS0 hS0 Cardinal.aleph0_ne_zero).symm
  obtain ⟨e⟩ := hSe
  -- the encoding: coordinate `s` is `b s` exactly when `p (e s).1 = (e s).2`, and `a s` otherwise
  let Φ : (S → ℕ) → (∀ s, X s) := fun p s => if p (e s).1 = (e s).2 then b s else a s
  have hΦc : Continuous Φ := by
    refine continuous_pi fun s => ?_
    have hg : Continuous (fun n : ℕ => if n = (e s).2 then b s else a s) :=
      continuous_of_discreteTopology
    exact hg.comp (continuous_apply (e s).1)
  have hΦb : ∀ (p : S → ℕ) (i : S) (k : ℕ),
      Φ p (e.symm (i, k)) = b (e.symm (i, k)) ↔ p i = k := by
    intro p i k
    simp only [Φ, Equiv.apply_symm_apply]
    by_cases h : p i = k
    · simp [h]
    · simp [h, hab]
  have hΦU : ∀ (p : S → ℕ) (s : S), Φ p s ≠ a s ↔ Φ p s = b s := by
    intro p s
    simp only [Φ]
    split_ifs
    · simp [(hab s).symm]
    · simp [hab s]
  -- the inverse: read off each coordinate `p i` as the unique `k` with `b` at `e.symm (i, k)`
  let Ψ : (∀ s, X s) → (S → ℕ) := fun y i =>
    if h : ∃ k : ℕ, y (e.symm (i, k)) = b (e.symm (i, k)) then h.choose else 0
  have hΨΦ : ∀ (p : S → ℕ) (i : S), Ψ (Φ p) i = p i := by
    intro p i
    have h : ∃ k : ℕ, Φ p (e.symm (i, k)) = b (e.symm (i, k)) :=
      ⟨p i, (hΦb p i (p i)).2 rfl⟩
    show (if h' : ∃ k : ℕ, Φ p (e.symm (i, k)) = b (e.symm (i, k)) then h'.choose else 0) = p i
    simp only [h, dite_true]
    exact ((hΦb p i _).1 h.choose_spec).symm
  have hΨp : ∀ p : S → ℕ, Ψ (Φ p) = p := fun p => funext (hΨΦ p)
  have hΨc : Continuous (fun y : Set.range Φ => Ψ y.1) := by
    refine continuous_pi fun i => ?_
    refine continuous_discrete_rng.2 fun k => ?_
    have hopen : IsOpen ((fun x : ∀ s, X s => x (e.symm (i, k))) ⁻¹'
        ({a (e.symm (i, k))}ᶜ : Set (X (e.symm (i, k))))) :=
      isOpen_compl_singleton.preimage (continuous_apply _)
    have hset : ((fun y : Set.range Φ => Ψ y.1 i) ⁻¹' {k}) = Subtype.val ⁻¹'
        ((fun x : ∀ s, X s => x (e.symm (i, k))) ⁻¹'
          ({a (e.symm (i, k))}ᶜ : Set (X (e.symm (i, k))))) := by
      ext ⟨y, hy⟩
      obtain ⟨p, rfl⟩ := hy
      show Ψ (Φ p) i = k ↔ Φ p (e.symm (i, k)) ≠ a (e.symm (i, k))
      rw [hΦU p (e.symm (i, k)), hΦb p i k, hΨΦ p i]
    rw [hset]
    exact hopen.preimage continuous_subtype_val
  let H : (S → ℕ) ≃ₜ Set.range Φ :=
    { toFun := fun p => ⟨Φ p, p, rfl⟩
      invFun := fun y => Ψ y.1
      left_inv := fun p => hΨp p
      right_inv := by
        rintro ⟨y, p, rfl⟩
        apply Subtype.ext
        show Φ (Ψ (Φ p)) = Φ p
        rw [hΨp p]
      continuous_toFun := hΦc.subtype_mk _
      continuous_invFun := hΨc }
  obtain ⟨hT1r, hNr⟩ := isNormalSpace_iff.1 (hall (Set.range Φ))
  have := hT1r
  have := hNr
  exact not_isNormalSpace_nat_pi hS (isNormalSpace_iff.2 ⟨H.symm.t1Space, H.symm.normalSpace⟩)

end Engelking
