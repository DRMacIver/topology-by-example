import Engelking.Glossary.Ch5
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_6.I3_6_11
import Engelking.Ch3.S3_6.I3_6_13
import Engelking.Ch3.S3_6.I3_6_20
open Set Topology
namespace Engelking

universe u

-- the two-point space carries the discrete topology, so its standard instances come from `Bool`
private instance : CompactSpace TwoPoint := inferInstanceAs (CompactSpace Bool)
private instance : SecondCountableTopology TwoPoint := inferInstanceAs (SecondCountableTopology Bool)
private instance : Nonempty TwoPoint := inferInstanceAs (Nonempty Bool)

-- LOCAL DEF: the index set `𝔉` of all mappings `D(𝔠) → D` (Example 3.6.20 and 5.1.23), of cardinality `2^𝔠`.
abbrev BingIndex : Type u := DiscreteSpace Cardinal.continuum.{u} → TwoPoint

-- LOCAL DEF: the Cantor cube `D^{2^𝔠} = ∏_{f ∈ 𝔉} D_f`, with `D_f = D`.
abbrev BingCube : Type u := BingIndex → TwoPoint

-- LOCAL DEF: the Tychonoff cube `I^{2^𝔠} = ∏_{f ∈ 𝔉} I_f`, with `I_f = I`.
abbrev BingTychonoffCube : Type u := BingIndex → unitInterval

-- LOCAL DEF: the Čech–Stone compactification `βD(𝔠)` of the discrete space `D(𝔠)`, from the glossary's `betaCompactification`.
noncomputable def betaDiscrete : Compactification (DiscreteSpace Cardinal.continuum.{u}) :=
  betaCompactification _ (isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩)

-- LOCAL DEF: the diagonal embedding `F = Δ_{f ∈ 𝔉} f : D(𝔠) → D^{2^𝔠}` of Example 3.6.20 / 5.1.23.
noncomputable def bingDiagonal' : DiscreteSpace Cardinal.continuum.{u} → BingCube.{u} :=
  diagonalMap (Y := fun _ : BingIndex => TwoPoint) (fun f => f)

section Helpers

open scoped Classical

variable {S : Type u}

/-- Basic cylinder determined by a finite set of coordinates and their prescribed values. -/
private def cylSet (p : Finset S × (S → ℕ)) : Set (S → ℕ) := {x | ∀ s ∈ p.1, x s = p.2 s}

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
          obtain ⟨s, hs⟩ := Finset.ne_empty_iff_nonempty.1 hne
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

/-- Countable chain condition for products of second countable spaces: a family of pairwise disjoint
nonempty open sets of a product is countable. (Each open set contains a basic box with finitely many
constrained coordinates; boxes are coded by natural numbers and reduced to the cylinder lemma above.) -/
private theorem countable_of_pairwise_disjoint_pi {I : Type u} {Y : I → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, SecondCountableTopology (Y i)] [∀ i, Nonempty (Y i)]
    {T : Type u} (W : T → Set (∀ i, Y i)) (hW : ∀ t, IsOpen (W t)) (hne : ∀ t, (W t).Nonempty)
    (hd : Pairwise (fun t t' => Disjoint (W t) (W t'))) : Countable T := by
  choose b hbc hb using fun i => TopologicalSpace.exists_countable_basis (Y i)
  have : ∀ i, Countable (b i) := fun i => (hbc i).to_subtype
  choose e he using fun i => Countable.exists_injective_nat (b i)
  -- code of a basic set (junk value off the basis, never used)
  let code : ∀ i, Set (Y i) → ℕ := fun i B => if hB : B ∈ b i then e i ⟨B, hB⟩ else 0
  have hcode : ∀ i B B', B ∈ b i → B' ∈ b i → code i B = code i B' → B = B' := by
    intro i B B' hB hB' h
    have h1 : code i B = e i ⟨B, hB⟩ := by simp only [code, hB, ↓reduceDIte]
    have h2 : code i B' = e i ⟨B', hB'⟩ := by simp only [code, hB', ↓reduceDIte]
    rw [h1, h2] at h
    exact congrArg Subtype.val (he i h)
  -- every nonempty open set contains a box `{y | ∀ i ∈ F, y i ∈ B i}` with basic sets `B i`
  have hcover : ∀ t, ∃ (F : Finset I) (B : (i : I) → Set (Y i)), (∀ i, B i ∈ b i) ∧
      (∀ i, (B i).Nonempty) ∧ {y : ∀ i, Y i | ∀ i ∈ F, y i ∈ B i} ⊆ W t := by
    intro t
    obtain ⟨y, hy⟩ := hne t
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 (hW t) y hy
    have hv : ∀ i, ∃ v ∈ b i, y i ∈ v ∧ v ⊆ (if i ∈ F then u i else univ) := by
      intro i
      by_cases hi : i ∈ F
      · obtain ⟨v, hv, hyv, hvu⟩ := (hb i).2.exists_subset_of_mem_open (hu i hi).2 (hu i hi).1
        exact ⟨v, hv, hyv, by simp only [hi, ↓reduceIte]; exact hvu⟩
      · obtain ⟨v, hv, hyv, hvu⟩ := (hb i).2.exists_subset_of_mem_open (mem_univ (y i)) isOpen_univ
        exact ⟨v, hv, hyv, by simp only [hi, ↓reduceIte]; exact subset_univ v⟩
    choose B hBb hBy hBsub using hv
    refine ⟨F, B, hBb, fun i => ⟨y i, hBy i⟩, fun z hz => hsub ?_⟩
    intro i hi
    have hi' : i ∈ F := Finset.mem_coe.1 hi
    have := hBsub i
    simp only [hi', ↓reduceIte] at this
    exact this (hz i hi')
  choose F B hBb hBne hBW using hcover
  let L : T → I → ℕ := fun t i => code i (B t i)
  -- two boxes whose labels agree on common coordinates meet, so they cannot be disjoint
  have hbox : ∀ s t, s ≠ t → ∀ x : I → ℕ, (∀ i ∈ F s, x i = L s i) → (∀ i ∈ F t, x i = L t i) →
      False := by
    intro s t hst x hxs hxt
    obtain ⟨y, hys, hyt⟩ : ∃ y : ∀ i, Y i, (∀ i ∈ F s, y i ∈ B s i) ∧ (∀ i ∈ F t, y i ∈ B t i) := by
      refine ⟨fun i => if i ∈ F s then (hBne s i).some else (hBne t i).some, fun i hi => ?_,
        fun i hi => ?_⟩
      · simp only [hi, ↓reduceIte]
        exact (hBne s i).some_mem
      · by_cases his : i ∈ F s
        · have hagree : B s i = B t i :=
            hcode i _ _ (hBb s i) (hBb t i) ((hxs i his).symm.trans (hxt i hi))
          simp only [his, ↓reduceIte]
          exact hagree.subset (hBne s i).some_mem
        · simp only [his, ↓reduceIte]
          exact (hBne t i).some_mem
    exact Set.disjoint_left.1 (hd hst) (hBW s hys) (hBW t hyt)
  have hcyl : ∀ s t, s ≠ t → Disjoint (cylSet (F s, L s)) (cylSet (F t, L t)) := by
    intro s t hst
    exact Set.disjoint_left.2 fun x hx1 hx2 => hbox s t hst x hx1 hx2
  have hcount : (Set.range fun t => (F t, L t)).Countable := by
    apply countable_of_disjoint_cyl
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne'
    have hst : s ≠ t := by
      rintro rfl
      exact hne' rfl
    exact hcyl s t hst
  have : Countable (Set.range fun t => (F t, L t)) := hcount.to_subtype
  let g : T → Set.range (fun t => (F t, L t)) := fun t => ⟨(F t, L t), ⟨t, rfl⟩⟩
  have hg : Function.Injective g := by
    intro s t hst
    by_contra hne'
    obtain ⟨hF, hL⟩ := Prod.mk.inj (congrArg Subtype.val hst)
    have h1 : L s ∈ cylSet (F s, L s) := fun i _ => rfl
    have h2 : L s ∈ cylSet (F t, L t) := fun i _ => congrFun hL i
    exact Set.disjoint_left.1 (hcyl s t hne') h1 h2
  exact hg.countable

end Helpers

/-- Engelking 5.1.D.bing-remark (auxiliary). For a homeomorphic embedding `h` of `D(𝔠)` into a compact
Hausdorff space `X` whose closure of image is `βD(𝔠)` (compatibly), disjoint subsets of `D(𝔠)` have
disjoint closures in `X`: the function `βD(𝔠) → 2` extending the indicator of `A` separates them. -/
private theorem disjoint_closure_image_of_hcl {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : DiscreteSpace Cardinal.continuum.{u} → X)
    (hcl : ∃ φ : closure (Set.range h) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨h x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x)
    (A B : Set (DiscreteSpace Cardinal.continuum.{u})) (hAB : Disjoint A B) :
    Disjoint (closure (h '' A)) (closure (h '' B)) := by
  classical
  obtain ⟨φ, hφ⟩ := hcl
  let g : DiscreteSpace Cardinal.continuum.{u} → Bool := fun x => decide (x ∈ A)
  have hg : Continuous g := continuous_of_discreteTopology
  let F : StoneCech (DiscreteSpace Cardinal.continuum.{u}) → Bool := stoneCechExtend hg
  have hF : Continuous F := continuous_stoneCechExtend hg
  have hFc : ∀ x, F (stoneCechUnit x) = g x := fun x => congrFun (stoneCechExtend_extends hg) x
  let G : closure (Set.range h) → Bool := fun y => F (φ y)
  have hG : Continuous G := hF.comp φ.continuous
  have hTA : IsClosed (Subtype.val '' (G ⁻¹' {true}) : Set X) :=
    (isClosed_closure.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).1
      ((isClosed_discrete ({true} : Set Bool)).preimage hG)
  have hTB : IsClosed (Subtype.val '' (G ⁻¹' {false}) : Set X) :=
    (isClosed_closure.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).1
      ((isClosed_discrete ({false} : Set Bool)).preimage hG)
  have hsubA : closure (h '' A) ⊆ Subtype.val '' (G ⁻¹' {true}) := by
    refine closure_minimal ?_ hTA
    rintro _ ⟨a, ha, rfl⟩
    refine ⟨⟨h a, subset_closure (Set.mem_range_self a)⟩, ?_, rfl⟩
    show F (φ _) = true
    rw [hφ a]
    show F (stoneCechUnit a) = true
    rw [hFc a]
    simp [g, ha]
  have hsubB : closure (h '' B) ⊆ Subtype.val '' (G ⁻¹' {false}) := by
    refine closure_minimal ?_ hTB
    rintro _ ⟨b, hb, rfl⟩
    refine ⟨⟨h b, subset_closure (Set.mem_range_self b)⟩, ?_, rfl⟩
    have hbA : b ∉ A := fun hbA => Set.disjoint_left.1 hAB hbA hb
    show F (φ _) = false
    rw [hφ b]
    show F (stoneCechUnit b) = false
    rw [hFc b]
    simp [g, hbA]
  have hdis : Disjoint (Subtype.val '' (G ⁻¹' {true}) : Set X) (Subtype.val '' (G ⁻¹' {false})) := by
    rw [Set.disjoint_left]
    rintro _ ⟨y1, hy1, rfl⟩ ⟨y2, hy2, hy12⟩
    have hy : y2 = y1 := Subtype.ext hy12
    rw [hy] at hy2
    have e1 : G y1 = true := hy1
    have e2 : G y1 = false := hy2
    rw [e1] at e2
    exact Bool.noConfusion e2
  exact Disjoint.mono hsubA hsubB hdis

/-- Engelking 5.1.22 (bridge). If `T1` holds in `X`, the points of `X_M` are closed. -/
private theorem isClosed_singleton_modified {X : Type u} [TopologicalSpace X] [T2Space X]
    (M : Set X) (y : X) : IsClosed[modifiedTopology M] ({y} : Set X) :=
  (@isOpen_compl_iff X ({y} : Set X) (modifiedTopology M)).1
    (isOpen_modified_of_isOpen isOpen_compl_singleton)

/-- Engelking 5.1.22 (auxiliary). In `X_M`, if `Q` is closed and `a ∈ M ∖ Q`-side point `a ∈ M` lies in the
closure of `Q ∖ M`, then `a ∈ Q`. -/
private theorem mem_of_mem_closure_modified {X : Type u} [TopologicalSpace X] (M : Set X)
    (Q : Set X) (hQ : IsClosed[modifiedTopology M] Q) (a : X) (haM : a ∈ M)
    (ha : a ∈ closure (Q ∩ Mᶜ)) : a ∈ Q := by
  by_contra haQ
  have hopen : IsOpen[modifiedTopology M] Qᶜ := (@isOpen_compl_iff X Q (modifiedTopology M)).2 hQ
  obtain ⟨U1, hU1, K1, hK1, hW⟩ := hopen
  have hsub : U1 ⊆ Qᶜ := by
    rw [hW]
    exact subset_union_left
  have haU1 : a ∈ U1 := by
    have haQc : a ∈ Qᶜ := haQ
    rw [hW] at haQc
    rcases haQc with h1 | h1
    · exact h1
    · exact absurd haM (hK1 h1)
  obtain ⟨b, hbU1, hbQ⟩ := mem_closure_iff.1 ha U1 hU1 haU1
  exact hsub hbU1 hbQ.1

/-- Engelking 5.1.D.bing-remark (auxiliary). If `X` is compact Hausdorff, and any two disjoint subsets of `M`
have disjoint closures in `X`, then `X_M` is normal. -/
private theorem isNormalSpace_modified_of_disjoint {X : Type u} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] {T : Type u} (h : T → X)
    (hdisj : ∀ A B : Set T, Disjoint A B → Disjoint (closure (h '' A)) (closure (h '' B))) :
    IsNormalSpace (ModifiedSpace X (Set.range h)) := by
  refine ⟨⟨fun y => isClosed_singleton_modified (Set.range h) y⟩, ?_⟩
  rintro (A : Set X) (B : Set X) hA hB hAB
  have hA' : IsClosed[modifiedTopology (Set.range h)] A := hA
  have hB' : IsClosed[modifiedTopology (Set.range h)] B := hB
  have hAB' : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
  have hAM : Disjoint (closure (A ∩ Set.range h)) (closure (B ∩ Set.range h)) := by
    have e1 : A ∩ Set.range h = h '' (h ⁻¹' A) := Set.image_preimage_eq_inter_range.symm
    have e2 : B ∩ Set.range h = h '' (h ⁻¹' B) := Set.image_preimage_eq_inter_range.symm
    rw [e1, e2]
    exact hdisj _ _ (Set.disjoint_left.2 fun x hxA hxB => Set.disjoint_left.1 hAB' hxA hxB)
  obtain ⟨U, V, hU, hV, hCA, hCB, hUV⟩ := normal_separation isClosed_closure isClosed_closure hAM
  -- points of `M` in `A` are not in the closure of `B ∖ M`, and symmetrically
  have hna : ∀ a ∈ A ∩ Set.range h, a ∉ closure (B ∩ (Set.range h)ᶜ) := fun a ha hc =>
    Set.disjoint_left.1 hAB' ha.1 (mem_of_mem_closure_modified (Set.range h) B hB' a ha.2 hc)
  have hnb : ∀ b ∈ B ∩ Set.range h, b ∉ closure (A ∩ (Set.range h)ᶜ) := fun b hb hc =>
    Set.disjoint_left.1 hAB' (mem_of_mem_closure_modified (Set.range h) A hA' b hb.2 hc) hb.1
  let O : Set X := U ∩ (closure (B ∩ (Set.range h)ᶜ))ᶜ
  let P : Set X := V ∩ (closure (A ∩ (Set.range h)ᶜ))ᶜ
  have hO : IsOpen O := hU.inter isClosed_closure.isOpen_compl
  have hP : IsOpen P := hV.inter isClosed_closure.isOpen_compl
  have hW1 : IsOpen[modifiedTopology (Set.range h)] (O ∪ (A ∩ (Set.range h)ᶜ)) :=
    ⟨O, hO, A ∩ (Set.range h)ᶜ, Set.inter_subset_right, rfl⟩
  have hW2 : IsOpen[modifiedTopology (Set.range h)] (P ∪ (B ∩ (Set.range h)ᶜ)) :=
    ⟨P, hP, B ∩ (Set.range h)ᶜ, Set.inter_subset_right, rfl⟩
  refine ⟨O ∪ (A ∩ (Set.range h)ᶜ), P ∪ (B ∩ (Set.range h)ᶜ), hW1, hW2, ?_, ?_, ?_⟩
  · intro a ha
    by_cases hr : a ∈ Set.range h
    · exact Or.inl ⟨hCA (subset_closure ⟨ha, hr⟩), hna a ⟨ha, hr⟩⟩
    · exact Or.inr ⟨ha, hr⟩
  · intro b hb
    by_cases hr : b ∈ Set.range h
    · exact Or.inl ⟨hCB (subset_closure ⟨hb, hr⟩), hnb b ⟨hb, hr⟩⟩
    · exact Or.inr ⟨hb, hr⟩
  · apply Set.disjoint_iff_inter_eq_empty.1
    refine Set.disjoint_left.2 fun x hx1 hx2 => ?_
    rcases hx1 with hxO | hxA
    · rcases hx2 with hxP | hxB
      · exact Set.disjoint_left.1 hUV hxO.1 hxP.1
      · exact hxO.2 (subset_closure hxB)
    · rcases hx2 with hxP | hxB
      · exact hxP.2 (subset_closure hxA)
      · exact Set.disjoint_left.1 hAB' hxA.1 hxB.1

/-- Engelking 5.1.D.bing-remark (auxiliary). If `h` is an embedding of the discrete space `D(𝔠)` into
`X` and the open sets of `X` satisfy the countable chain condition, then `X_M` (`M = h(D(𝔠))`) is not
collectionwise normal: the points of `M` form a closed discrete family which cannot be expanded. -/
private theorem not_isCollectionwiseNormal_modified {X : Type u} [TopologicalSpace X] [T2Space X]
    (h : DiscreteSpace Cardinal.continuum.{u} → X) (hemb : IsEmbedding h)
    (hccc : ∀ (T : Type u) (W : T → Set X), (∀ t, IsOpen (W t)) → (∀ t, (W t).Nonempty) →
      Pairwise (fun t t' => Disjoint (W t) (W t')) → Countable T) :
    ¬ IsCollectionwiseNormal (ModifiedSpace X (Set.range h)) := by
  intro hCWN
  obtain ⟨-, hcw⟩ := hCWN
  have hdf : DiscreteFamily (X := ModifiedSpace X (Set.range h))
      (fun x : DiscreteSpace Cardinal.continuum.{u} => ({h x} : Set X)) := by
    intro z
    by_cases hz : (z : X) ∈ Set.range h
    · obtain ⟨x0, hx0⟩ := hz
      have hind : IsOpen[TopologicalSpace.induced h inferInstance]
          ({x0} : Set (DiscreteSpace Cardinal.continuum.{u})) := by
        rw [← hemb.eq_induced]
        exact isOpen_discrete _
      obtain ⟨t, ht, hte⟩ := isOpen_induced_iff.1 hind
      have hx0t : x0 ∈ h ⁻¹' t := by
        rw [hte]
        exact mem_singleton x0
      have hto : IsOpen[modifiedTopology (Set.range h)] t := isOpen_modified_of_isOpen ht
      refine ⟨t, ⟨hto, ?_⟩, ?_⟩
      · rw [← hx0]
        exact hx0t
      · have key : ∀ s, (t ∩ ({h s} : Set X)).Nonempty → s = x0 := by
          rintro s ⟨y, hyt, hys⟩
          have hyh : y = h s := hys
          rw [hyh] at hyt
          have : s ∈ h ⁻¹' t := hyt
          rw [hte] at this
          exact this
        exact fun s hs s' hs' => (key s hs).trans (key s' hs').symm
    · refine ⟨(Set.range h)ᶜ, ⟨⟨∅, isOpen_empty, (Set.range h)ᶜ, subset_rfl, (empty_union _).symm⟩, hz⟩, ?_⟩
      have hempty : ∀ s, ¬ ((Set.range h)ᶜ ∩ ({h s} : Set X)).Nonempty := by
        rintro s ⟨y, hy1, hy2⟩
        have : y = h s := hy2
        rw [this] at hy1
        exact hy1 ⟨s, rfl⟩
      exact fun s hs => absurd hs (hempty s)
  have hcl : ∀ x : DiscreteSpace Cardinal.continuum.{u},
      IsClosed[modifiedTopology (Set.range h)] ({h x} : Set X) :=
    fun x => isClosed_singleton_modified (Set.range h) (h x)
  obtain ⟨V, hVo, hVsub, hVdisc⟩ := hcw (DiscreteSpace Cardinal.continuum.{u})
    (fun x => ({h x} : Set X)) hcl hdf
  have hUex : ∀ x, ∃ U : Set X, IsOpen U ∧ U ⊆ V x ∧ h x ∈ U := by
    intro x
    obtain ⟨U', hU', K', hK', hVeq⟩ := hVo x
    have hmem : h x ∈ V x := hVsub x (mem_singleton (h x))
    rw [hVeq] at hmem
    rcases hmem with h1 | h1
    · refine ⟨U', hU', ?_, h1⟩
      rw [hVeq]
      exact subset_union_left
    · exact absurd (mem_range_self x) (hK' h1)
  choose U hUo hUV hUh using hUex
  have hdisj : Pairwise (fun x y => Disjoint (U x) (U y)) := by
    intro x y hxy
    refine Set.disjoint_left.2 fun z hzx hzy => ?_
    obtain ⟨W, hW, hsub⟩ := hVdisc z
    have hzW : z ∈ W := hW.2
    have hx : x ∈ {s | (W ∩ V s).Nonempty} := ⟨z, hzW, hUV x hzx⟩
    have hy : y ∈ {s | (W ∩ V s).Nonempty} := ⟨z, hzW, hUV y hzy⟩
    exact hxy (hsub hx hy)
  have hcount := hccc _ U hUo (fun x => ⟨h x, hUh x⟩) hdisj
  have hle := Cardinal.mk_le_aleph0 (α := DiscreteSpace Cardinal.continuum.{u})
  rw [mk_discreteSpace] at hle
  exact absurd hle (not_le.2 Cardinal.aleph0_lt_continuum)

/-- Engelking 5.1.D.bing-remark. The closure of the diagonal image of `D(𝔠)` in `D^{2^𝔠}` is a
Čech–Stone compactification of `D(𝔠)`, with the diagonal map corresponding to the canonical embedding. -/
theorem closure_range_bingDiagonal_homeomorph_betaDiscrete :
    ∃ φ : closure (Set.range bingDiagonal'.{u}) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨bingDiagonal' x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x := by
  obtain ⟨f, hf⟩ := exists_homeomorph_closure_exampleDiagonal_betaCompactification
    Cardinal.continuum.{u} Cardinal.aleph0_le_continuum (isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩)
  exact ⟨f, hf⟩

/-- Engelking 5.1.D.bing-remark. For any homeomorphic embedding `h` of `D(𝔠)` into the Cantor cube
`D^{2^𝔠}` whose closure of image is `βD(𝔠)` (with `h` corresponding to the canonical embedding), the
modified space `(D^{2^𝔠})_{h(D(𝔠))}` is normal and not collectionwise normal. -/
theorem normal_and_not_collectionwiseNormal_modifiedSpace_of_embedding_cantorCube
    (h : DiscreteSpace Cardinal.continuum.{u} → BingCube.{u})
    (hemb : IsEmbedding h)
    (hcl : ∃ φ : closure (Set.range h) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨h x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x) :
    IsNormalSpace (ModifiedSpace BingCube.{u} (Set.range h)) ∧
      ¬ IsCollectionwiseNormal (ModifiedSpace BingCube.{u} (Set.range h)) :=
  ⟨isNormalSpace_modified_of_disjoint h (fun A B hAB => disjoint_closure_image_of_hcl h hcl A B hAB),
    not_isCollectionwiseNormal_modified h hemb
      (fun _ W hW hne hd => countable_of_pairwise_disjoint_pi (Y := fun _ : BingIndex => TwoPoint)
        W hW hne hd)⟩

/-- Engelking 5.1.D.bing-remark. The same conclusion for any homeomorphic embedding `h` of `D(𝔠)` into
the Tychonoff cube `I^{2^𝔠}` whose closure of image is `βD(𝔠)` (with `h` corresponding to the canonical
embedding): the modified space `(I^{2^𝔠})_{h(D(𝔠))}` is normal and not collectionwise normal. -/
theorem normal_and_not_collectionwiseNormal_modifiedSpace_of_embedding_tychonoffCube
    (h : DiscreteSpace Cardinal.continuum.{u} → BingTychonoffCube.{u})
    (hemb : IsEmbedding h)
    (hcl : ∃ φ : closure (Set.range h) ≃ₜ betaDiscrete.{u},
      ∀ x : DiscreteSpace Cardinal.continuum.{u},
        φ ⟨h x, subset_closure (Set.mem_range_self x)⟩ = betaDiscrete.c x) :
    IsNormalSpace (ModifiedSpace BingTychonoffCube.{u} (Set.range h)) ∧
      ¬ IsCollectionwiseNormal (ModifiedSpace BingTychonoffCube.{u} (Set.range h)) :=
  ⟨isNormalSpace_modified_of_disjoint h (fun A B hAB => disjoint_closure_image_of_hcl h hcl A B hAB),
    not_isCollectionwiseNormal_modified h hemb
      (fun _ W hW hne hd => countable_of_pairwise_disjoint_pi (Y := fun _ : BingIndex => unitInterval)
        W hW hne hd)⟩

end Engelking
