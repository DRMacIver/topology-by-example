/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTLemma32
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# The finite powers of the Cao–Tomita space are Baire

Let `X = ctSet A` be the Cao–Tomita space (see `CTDefs.lean`) over a well-order `K` of regular
cofinality `> 𝔠` whose initial segments are smaller than its cofinality, where every `A z` is
stationary and consists of elements of the form `γ*`. We show that `Fin m → X` is a Baire space
for every `m` (`baireSpace_pow_ctSet`).

This is Claim 3.3.1 of J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris
topology*, Proc. Amer. Math. Soc. 135 (2007), Example 3.3 (read directly), whose proof we
follow; the paper only sketches the first step (stationarity of `W`), which we write out.

We store an `m`-tuple of points of the ambient space `ℕ → Letter K` as one sequence of columns
`P : ℕ → (Fin m → Letter K)`. Given dense open sets `O i` and a nonempty open set `V` of this
space:
1. the set `W` of `α` such that some `P ∈ V ∩ ⋂ O i` has `f* = α` in every coordinate is
   stationary (`isStationary_W`): given a club, we build nested cylinders alternately refining
   into the `O i` and appending a common element of the club above all earlier entries;
2. `W` is covered by `𝔠` sets `W_{y,h}`, so one of them is stationary, and the Fleissner–Kunen
   lemma (`exists_club_subset_W`) gives a club `C` with `C ∩ StarSet K ⊆ W_{y,h}`;
3. choosing `ŷ` that differs from every `y_j` everywhere and is bounded by `m`, we have
   `ŷ ∈ I_{y_j}` for all `j`, and an element of `A ŷ ∩ C` gives a point of `X ^ m` in
   `V ∩ ⋂ O i`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order Topology PiNat

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

universe u

/-- A space is Baire if it embeds with dense range in a space `T` such that the range meets
`V ∩ ⋂ O i` for all dense open `O i` and nonempty open `V` of `T`. -/
theorem baireSpace_of_isInducing {Z T : Type*} [TopologicalSpace Z] [TopologicalSpace T]
    {e : Z → T} (he : IsInducing e) (hd : ∀ V : Set T, IsOpen V → V.Nonempty →
      (V ∩ range e).Nonempty)
    (hcrit : ∀ O : ℕ → Set T, (∀ i, IsOpen (O i)) → (∀ i, Dense (O i)) →
      ∀ V : Set T, IsOpen V → V.Nonempty → ∃ z, e z ∈ V ∩ ⋂ i, O i) :
    BaireSpace Z := by
  refine ⟨fun G hGo hGd => ?_⟩
  choose O hO hOG using fun i => he.isOpen_iff.1 (hGo i)
  have hOd : ∀ i, Dense (O i) := by
    intro i
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨_, hzV, z, rfl⟩ := hd V hV hVne
    obtain ⟨z', hz'V, hz'G⟩ :=
      (hGd i).inter_open_nonempty _ (hV.preimage he.continuous) ⟨z, hzV⟩
    exact ⟨e z', hz'V, by rw [← hOG i] at hz'G; exact hz'G⟩
  rw [dense_iff_inter_open]
  intro U hU ⟨z₀, hz₀⟩
  obtain ⟨V, hV, rfl⟩ := he.isOpen_iff.1 hU
  obtain ⟨z, hzV, hzO⟩ := hcrit O hO hOd V hV ⟨e z₀, hz₀⟩
  refine ⟨z, hzV, mem_iInter.2 fun i => ?_⟩
  rw [← hOG i]
  exact mem_iInter.1 hzO i

/-- If `f` takes the value `c k` at a position `L k ≥ k`, all earlier values being below `c k`,
then `f* = sup c`. -/
theorem isStar_of_records {K : Type*} [LinearOrder K] {f : ℕ → K} {L : ℕ → ℕ}
    (hL : ∀ k, k ≤ L k) {c : ℕ → K} (hval : ∀ k, f (L k) = c k)
    (hlt : ∀ k, ∀ i < L k, f i < c k) {α : K} (hα : IsLUB (range c) α) : IsStar f α := by
  refine ⟨fun i => (hlt (i + 1) i (by have := hL (i + 1); omega)).trans_le
    (hα.1 ⟨i + 1, rfl⟩), fun β hβ => ?_⟩
  by_contra hne
  simp only [not_exists, not_le] at hne
  refine (hα.2 fun _ ⟨k, hk⟩ => ?_).not_gt hβ
  rw [← hk, ← hval k]
  exact (hne _).le

variable {K : Type u} [LinearOrder K] {A : (ℕ → ℕ) → Set K} {m : ℕ}

/-- A column: an `m`-tuple of letters. -/
abbrev Col (K : Type u) (m : ℕ) := Fin m → Letter K

/-- The `K`-part of a sequence of columns. -/
def kpart (P : ℕ → Col K m) : ℕ → Fin m → K := fun i j => (P i j).fv

/-- The `ℕ`-part of a sequence of columns. -/
def ypart (P : ℕ → Col K m) : ℕ → Fin m → ℕ := fun i j => (P i j).yv

/-- The sequence of columns with given `ℕ`- and `K`-parts. -/
def join (y : ℕ → Fin m → ℕ) (F : ℕ → Fin m → K) : ℕ → Col K m := fun i j => ⟨y i j, F i j⟩

/-- The `j`-th coordinate point of a sequence of columns. -/
def column (P : ℕ → Col K m) (j : Fin m) : Amb K := fun i => P i j

/-- The embedding of `X ^ m` into the space of sequences of columns. -/
def powEmb (A : (ℕ → ℕ) → Set K) (m : ℕ) (q : Fin m → ctSet A) : ℕ → Col K m :=
  fun i j => (q j).val i

theorem isInducing_powEmb : IsInducing (powEmb A m) := by
  let sw : (Fin m → Amb K) ≃ₜ (ℕ → Col K m) :=
    { toEquiv := Equiv.piComm _
      continuous_toFun := continuous_pi fun i => continuous_pi fun j =>
        (continuous_apply i).comp (continuous_apply j)
      continuous_invFun := continuous_pi fun j => continuous_pi fun i =>
        (continuous_apply j).comp (continuous_apply i) }
  exact sw.isInducing.comp (IsInducing.piMap fun _ => IsInducing.subtypeVal)

variable [NoMaxOrder K] [Nonempty K]

/-- The range of `powEmb` meets every cylinder. -/
theorem exists_powEmb_mem_cylinder (hcof : ∀ z, IsCofinal (A z))
    (hstar : ∀ z, A z ⊆ StarSet K) (P : ℕ → Col K m) (ℓ : ℕ) :
    ∃ q : Fin m → ctSet A, powEmb A m q ∈ cylinder P ℓ := by
  choose x hx hxc using fun j => exists_mem_cylinder hcof hstar (column P j) ℓ
  exact ⟨fun j => ⟨x j, hx j⟩, fun i hi => funext fun j => hxc j i hi⟩

theorem dense_range_powEmb (hcof : ∀ z, IsCofinal (A z)) (hstar : ∀ z, A z ⊆ StarSet K)
    (V : Set (ℕ → Col K m)) (hV : IsOpen V) (hVne : V.Nonempty) :
    (V ∩ range (powEmb A m)).Nonempty := by
  obtain ⟨P, hP⟩ := hVne
  obtain ⟨_, ⟨Q, ℓ, rfl⟩, hPc, hcV⟩ :=
    (isTopologicalBasis_cylinders _).exists_subset_of_mem_open hP hV
  rw [← mem_cylinder_iff_eq.1 hPc] at hcV
  obtain ⟨q, hq⟩ := exists_powEmb_mem_cylinder hcof hstar P ℓ
  exact ⟨_, hcV hq, q, rfl⟩

variable [WellFoundedLT K]

omit [NoMaxOrder K] [Nonempty K] in
/-- A bounded set in a well-order has a least upper bound. -/
theorem exists_isLUB_of_bddAbove {s : Set K} (h : BddAbove s) : ∃ a, IsLUB s a :=
  ⟨wellFounded_lt.min (upperBounds s) h, wellFounded_lt.min_mem _ h,
    fun _ hb => not_lt.1 (wellFounded_lt.not_lt_min _ hb)⟩

/-- **Step 1.** The set `W` is stationary. -/
theorem isStationary_W (hK : ℵ₀ < cof K) {O : ℕ → Set (ℕ → Col K m)}
    (hO : ∀ i, IsOpen (O i)) (hOd : ∀ i, Dense (O i)) {V : Set (ℕ → Col K m)} (hV : IsOpen V)
    (hVne : V.Nonempty) :
    IsStationary {α | ∃ P ∈ V ∩ ⋂ i, O i, StarAll (kpart P) α} := by
  intro C hC
  have hstep : ∀ (i : ℕ) (P : ℕ → Col K m) (ℓ : ℕ), ∃ P' : ℕ → Col K m, ∃ L : ℕ, ∃ c ∈ C,
      ℓ ≤ L ∧ P' ∈ cylinder P ℓ ∧ cylinder P' (L + 1) ⊆ O i ∧ (∀ j, (P' L j).fv = c) ∧
      ∀ i' < L, ∀ j, (P' i' j).fv < c := by
    intro i P ℓ
    obtain ⟨R, hRc, hRO⟩ := (hOd i).inter_open_nonempty (cylinder P ℓ) (isOpen_cylinder _ _ _)
      ⟨P, self_mem_cylinder _ _⟩
    obtain ⟨_, ⟨R', ℓ₁, rfl⟩, hRc', hc'⟩ :=
      (isTopologicalBasis_cylinders _).exists_subset_of_mem_open
      (⟨hRO, hRc⟩ : R ∈ O i ∩ cylinder P ℓ) ((hO i).inter (isOpen_cylinder _ _ _))
    rw [← mem_cylinder_iff_eq.1 hRc'] at hc'
    let L := max ℓ ℓ₁
    obtain ⟨b, hb⟩ := exists_gt_of_finite (s := (fun q : ℕ × Fin m => (R q.1 q.2).fv) ''
      (Iio L ×ˢ Set.univ)) (((finite_Iio L).prod Set.finite_univ).image _)
    obtain ⟨c, hcC, hbc⟩ := hC.isCofinal b
    refine ⟨Function.update R L fun _ => ⟨0, c⟩, L, c, hcC, le_max_left _ _, fun i' hi' => ?_,
      fun Q hQ => ?_, fun j => by simp, fun i' hi' j => ?_⟩
    · rw [Function.update_of_ne (by omega)]
      exact hRc i' hi'
    · refine (hc' (cylinder_anti _ (le_max_right ℓ ℓ₁) fun i' hi' => ?_)).1
      rw [hQ i' (by omega), Function.update_of_ne (by omega)]
    · rw [Function.update_of_ne hi'.ne]
      exact (hb _ ⟨(i', j), ⟨hi', Set.mem_univ _⟩, rfl⟩).trans_le hbc
  choose stP stL stc hstc hℓL hcyl hOsub hval hlt using hstep
  obtain ⟨P₀, hP₀⟩ := hVne
  obtain ⟨_, ⟨R₀, ℓ₀, rfl⟩, hP₀c, hcV⟩ :=
    (isTopologicalBasis_cylinders _).exists_subset_of_mem_open hP₀ hV
  rw [← mem_cylinder_iff_eq.1 hP₀c] at hcV
  let s : ℕ → (ℕ → Col K m) × ℕ := fun k =>
    Nat.rec (P₀, ℓ₀) (fun k st => (stP k st.1 st.2, stL k st.1 st.2 + 1)) k
  have hs : ∀ k, s (k + 1) = (stP k (s k).1 (s k).2, stL k (s k).1 (s k).2 + 1) := fun _ => rfl
  let Lk : ℕ → ℕ := fun k => stL k (s k).1 (s k).2
  let ck : ℕ → K := fun k => stc k (s k).1 (s k).2
  have hlen : ∀ k, k ≤ (s k).2 := by
    intro k
    induction k with
    | zero => exact Nat.zero_le _
    | succ k ih => rw [hs]; have := hℓL k (s k).1 (s k).2; simp only; omega
  have hsnd : ∀ k, (s (k + 1)).2 = Lk k + 1 := fun _ => rfl
  have hmono : Monotone fun k => (s k).2 := monotone_nat_of_le_succ fun k => by
    have := hℓL k (s k).1 (s k).2
    simp only [hsnd]
    exact this.trans (Nat.le_succ _)
  have hnest : ∀ k k', k ≤ k' → (s k').1 ∈ cylinder (s k).1 (s k).2 := by
    intro k k' hkk'
    induction hkk' with
    | refl => exact self_mem_cylinder _ _
    | @step k' hle ih =>
      intro i hi
      have h2 : (s k).2 ≤ (s k').2 := hmono hle
      rw [hs]
      exact (hcyl k' (s k').1 (s k').2 i (by omega)).trans (ih i hi)
  let P : ℕ → Col K m := fun i => (s (i + 1)).1 i
  have hP : ∀ k, P ∈ cylinder (s k).1 (s k).2 := by
    intro k i hi
    rcases le_total k (i + 1) with hk | hk
    · exact hnest k (i + 1) hk i hi
    · exact (hnest (i + 1) k hk i (by have := hlen (i + 1); omega)).symm
  have hPL : ∀ k, ∀ i ≤ Lk k, P i = stP k (s k).1 (s k).2 i := fun k i hi => by
    have := hP (k + 1) i (by rw [hsnd]; omega)
    rw [this, hs]
  -- the supremum of the appended values
  have hbdd : BddAbove (range ck) := by
    refine .of_not_isCofinal fun h => (cof_le h).not_gt (hK.trans_le' ?_)
    simpa using mk_range_le_lift (f := ck)
  obtain ⟨α, hlub⟩ := exists_isLUB_of_bddAbove hbdd
  refine ⟨α, ⟨P, ⟨hcV (hP 0), mem_iInter.2 fun k => hOsub k (s k).1 (s k).2 ?_⟩, fun j =>
    isStar_of_records (L := Lk) (fun k => (hlen k).trans (hℓL k (s k).1 (s k).2)) (c := ck)
      (fun k => ?_) (fun k i hi => ?_) hlub⟩,
    hC.isLUB_mem (by rintro _ ⟨k, rfl⟩; exact hstc k (s k).1 (s k).2) (range_nonempty _) hlub⟩
  · intro i hi
    rw [hPL k i (Nat.lt_succ_iff.1 hi)]
  · simp only [kpart, hPL k (Lk k) le_rfl]
    exact hval k (s k).1 (s k).2 j
  · simp only [kpart, hPL k i hi.le]
    exact hlt k (s k).1 (s k).2 i hi j

/-- For every finite family of sequences there is a sequence bounded by `m` that differs from all
of them everywhere. -/
theorem exists_avoid (y : ℕ → Fin m → ℕ) : ∃ yh : ℕ → ℕ, ∀ i, yh i ≤ m ∧ ∀ j, yh i ≠ y i j := by
  have : ∀ i, ∃ k ∈ Finset.range (m + 1), k ∉ Finset.univ.image (y i) := fun i =>
    Finset.exists_mem_notMem_of_card_lt_card (by
      simpa using (Finset.card_image_le (s := Finset.univ) (f := y i)).trans_lt
        (by simp : (Finset.univ : Finset (Fin m)).card < m + 1))
  choose yh hyh hyn using this
  exact ⟨yh, fun i => ⟨by simpa [Nat.lt_succ_iff] using hyh i, fun j h =>
    hyn i (Finset.mem_image.2 ⟨j, Finset.mem_univ _, h.symm⟩)⟩⟩

variable [IsRegularCardinalOrder K]

/-- **Cao–Tomita, Claim 3.3.1.** All finite powers of the Cao–Tomita space are Baire. -/
theorem baireSpace_pow_ctSet (hK : ℵ₀ < cof K) (hsmall : ∀ ρ : K, #(Iic ρ) < cof K)
    (hc : lift.{u} (𝔠 : Cardinal.{0}) < cof K) (hstat : ∀ z, IsStationary (A z))
    (hstar : ∀ z, A z ⊆ StarSet K) (m : ℕ) :
    BaireSpace (Fin m → ctSet A) := by
  have hK' : cof K ≠ ℵ₀ := hK.ne'
  have hcof : ∀ z, IsCofinal (A z) := fun z => (hstat z).isCofinal
  refine baireSpace_of_isInducing isInducing_powEmb (dense_range_powEmb hcof hstar)
    fun O hO hOd V hV hVne => ?_
  have hW := isStationary_W hK hO hOd hV hVne
  -- the sets `W_{y,h}`
  let Ks : (ℕ → Fin m → ℕ) × (ℕ → ℕ) → Set (ℕ → Fin m → K) := fun yh =>
    {F | ∀ i, cylinder (join yh.1 F) (yh.2 i) ⊆ O i ∩ V}
  have hcover : {α | ∃ P ∈ V ∩ ⋂ i, O i, StarAll (kpart P) α} ⊆
      ⋃ yh, Wset (Ks yh) [] := by
    rintro α ⟨P, ⟨hPV, hPO⟩, hPα⟩
    have : ∀ i, ∃ ℓ, cylinder P ℓ ⊆ O i ∩ V := fun i => by
      obtain ⟨_, ⟨R, ℓ, rfl⟩, hPc, hc⟩ := (isTopologicalBasis_cylinders _).exists_subset_of_mem_open
        (⟨mem_iInter.1 hPO i, hPV⟩ : P ∈ O i ∩ V) ((hO i).inter hV)
      exact ⟨ℓ, by rwa [mem_cylinder_iff_eq.1 hPc]⟩
    choose h hh using this
    exact mem_iUnion.2 ⟨(ypart P, h), kpart P, fun i => hh i, fun i hi => absurd hi (by simp),
      hPα⟩
  have hι : lift.{u} #((ℕ → Fin m → ℕ) × (ℕ → ℕ)) < lift.{0} (cof K) := by
    rw [lift_uzero]
    refine lt_of_le_of_lt (lift_le.2 ?_) hc
    have h1 : #(ℕ → Fin m → ℕ) ≤ #(ℕ → ℕ) := by
      obtain ⟨g, hg⟩ : ∃ g : (Fin m → ℕ) → ℕ, Function.Injective g :=
        exists_injective_nat _
      exact mk_le_of_injective (f := fun F i => g (F i)) fun F F' h =>
        funext fun i => hg (congrFun h i)
    have h2 : #(ℕ → ℕ) = 𝔠 := by simp [aleph0_power_aleph0]
    rw [mk_prod, lift_id, lift_id]
    calc #(ℕ → Fin m → ℕ) * #(ℕ → ℕ) ≤ #(ℕ → ℕ) * #(ℕ → ℕ) := mul_le_mul_left h1 _
      _ = 𝔠 := by rw [h2, continuum_mul_self]
  obtain ⟨⟨y, h⟩, hyh⟩ := (isStationary_iUnion_iff hK' hι).1 (hW.mono hcover)
  have hcl : PrefixClosed (Ks (y, h)) := by
    intro F hF i Q hQ
    obtain ⟨G, hG, hGF⟩ := hF (h i)
    refine hG i fun i' hi' => ?_
    change Q i' = join y G i'
    rw [hQ i' hi']
    funext j
    simp only [join, hGF i' hi']
  obtain ⟨C, hC, hCW⟩ := exists_club_subset_W hK hsmall hcl hyh
  obtain ⟨yh, hyh'⟩ := exists_avoid y
  obtain ⟨β, hβA, hβC⟩ := hstat yh hC
  obtain ⟨F, hFK, -, hFβ⟩ := hCW β hβC (hstar yh hβA)
  have hPO : join y F ∈ V ∩ ⋂ i, O i := by
    refine ⟨(hFK 0 (self_mem_cylinder _ _)).2, mem_iInter.2 fun i => ?_⟩
    exact (hFK i (self_mem_cylinder _ _)).1
  refine ⟨fun j => ⟨column (join y F) j, yh, ⟨⟨m + 1, fun k hk => ?_⟩, fun n hn => ?_⟩, β, hβA,
    hFβ j⟩, hPO⟩
  · exact ((hyh' k).1).trans_lt (by omega)
  · exact absurd hn.symm ((hyh' n).2 j)

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
