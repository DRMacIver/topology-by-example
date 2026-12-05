import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_D_B1_B2
open Set Topology
namespace Engelking

/-- Engelking 1.2.2. The family of all intervals `[x, r[` with `x < r` and `r` rational
satisfies the base axioms (B1)-(B2). -/
theorem sorgenfreyBase_satisfies_B1_B2 : BaseAxioms sorgenfreyBase :=
  sorgenfreyBase_baseAxioms

/-- Each basic set `[x, q[` is open in the Sorgenfrey line (it is a member of the base). -/
theorem sorgenfreyBase_isOpen_aux {x : ℝ} {q : ℚ} (hxq : x < q) :
    IsOpen (X := SorgenfreyLine) (Ico x (q : ℝ) : Set ℝ) :=
  (isOpen_sorgenfreyLine_iff _).2
    ⟨{Ico x (q : ℝ)}, singleton_subset_iff.2 ⟨x, q, hxq, rfl⟩, (sUnion_singleton _).symm⟩

/-- Engelking 1.2.2. Every member of the Sorgenfrey base is open and closed in the
Sorgenfrey line. -/
theorem sorgenfreyBase_isClopen : ∀ U ∈ sorgenfreyBase, @IsClopen SorgenfreyLine _ U := by
  rintro U ⟨x, q, hxq, rfl⟩
  refine ⟨?_, sorgenfreyBase_isOpen_aux hxq⟩
  -- The complement `(-∞, x[ ∪ [q, ∞)` is open: every point of it has a basic neighbourhood
  -- `[z, r[` contained in it, so it is the union of the basic sets lying inside it.
  refine (isOpen_compl_iff (X := SorgenfreyLine) (s := (Ico x (q : ℝ) : Set ℝ))).1 ?_
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{V : Set ℝ | V ∈ sorgenfreyBase ∧ V ⊆ (Ico x (q : ℝ))ᶜ}, ?_, ?_⟩
  · intro V hV
    exact hV.1
  refine Subset.antisymm ?_ ?_
  · rintro (z : ℝ) hz
    have hz' : z ∉ Ico x (q : ℝ) := hz
    by_cases hzx : z < x
    · -- Points left of `x`: take a rational `r` with `z < r < x`.
      obtain ⟨r, hzr, hrx⟩ := exists_rat_btwn hzx
      refine ⟨Ico z (r : ℝ), ⟨⟨z, r, hzr, rfl⟩, ?_⟩, left_mem_Ico.2 hzr⟩
      intro w hw hwI
      obtain ⟨h1, h2⟩ := hw
      obtain ⟨h3, _⟩ := hwI
      linarith
    · -- Points at or right of `q`: take a rational `r > z`.
      have hxz : x ≤ z := not_lt.1 hzx
      have hqz : (q : ℝ) ≤ z := by
        by_contra hc
        exact hz' ⟨hxz, not_le.1 hc⟩
      obtain ⟨r, hzr⟩ := exists_rat_gt z
      refine ⟨Ico z (r : ℝ), ⟨⟨z, r, hzr, rfl⟩, ?_⟩, left_mem_Ico.2 hzr⟩
      intro w hw hwI
      obtain ⟨h1, _⟩ := hw
      obtain ⟨h4, _⟩ := hwI
      linarith
  · rintro w ⟨V, hV, hwV⟩
    exact hV.2 hwV

/-- The Sorgenfrey base is a family of at most continuum many sets: `[x, q[` is determined by
its infimum `x` and its supremum `q`. -/
theorem sorgenfreyBase_card_eq_continuum :
    Cardinal.mk ↥sorgenfreyBase = Cardinal.continuum := by
  apply le_antisymm
  · have hinj : Function.Injective
        (fun U : ↥sorgenfreyBase => (sInf (U : Set ℝ), sSup (U : Set ℝ))) := by
      rintro ⟨U, x, q, hxq, rfl⟩ ⟨V, y, r, hyr, rfl⟩ h
      dsimp only at h
      have h1 := congrArg Prod.fst h
      have h2 := congrArg Prod.snd h
      dsimp only at h1 h2
      rw [csInf_Ico hxq, csInf_Ico hyr] at h1
      rw [csSup_Ico hxq, csSup_Ico hyr] at h2
      have hq : q = r := by exact_mod_cast h2
      subst h1 hq
      rfl
    calc Cardinal.mk ↥sorgenfreyBase ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_le_of_injective hinj
      _ = Cardinal.continuum := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id, Cardinal.continuum_mul_self]
  · choose g hg using fun x : ℝ => exists_rat_gt x
    have hinj : Function.Injective
        (fun x : ℝ => (⟨Ico x (g x : ℝ), ⟨x, g x, hg x, rfl⟩⟩ : ↥sorgenfreyBase)) := by
      intro x y h
      have h' : Ico x (g x : ℝ) = Ico y (g y : ℝ) := congrArg Subtype.val h
      have hx : x ∈ Ico y (g y : ℝ) := h' ▸ left_mem_Ico.2 (hg x)
      have hy : y ∈ Ico x (g x : ℝ) := h'.symm ▸ left_mem_Ico.2 (hg y)
      exact le_antisymm hy.1 hx.1
    calc Cardinal.continuum = Cardinal.mk ℝ := Cardinal.mk_real.symm
      _ ≤ Cardinal.mk ↥sorgenfreyBase := Cardinal.mk_le_of_injective hinj

/-- Engelking 1.2.2. The weight of the Sorgenfrey line is the continuum. -/
theorem weight_sorgenfreyLine_eq_continuum :
    weight SorgenfreyLine = Cardinal.continuum := by
  apply le_antisymm
  · exact weight_le_iff.2 ⟨sorgenfreyBase, isBase_sorgenfreyBase,
      sorgenfreyBase_card_eq_continuum.le⟩
  · -- Lower bound: in any base `B`, some real `x` is not the least point of any member of `B`.
    have key : ∀ B : Set (Set SorgenfreyLine), IsBase B → Cardinal.continuum ≤ Cardinal.mk B := by
      intro B hB
      by_contra hlt
      rw [not_le] at hlt
      have hcov : ∃ x : ℝ, ¬ ∃ V ∈ B, (x : SorgenfreyLine) ∈ V ∧ ∀ y ∈ V, x ≤ (y : ℝ) := by
        by_contra hall
        rw [not_exists] at hall
        simp only [not_not] at hall
        choose g hgB hg using hall
        have hinj : Function.Injective (fun x : ℝ => (⟨g x, hgB x⟩ : ↥B)) := by
          intro x y h
          have hxy : g x = g y := congrArg Subtype.val h
          have h1 : x ≤ y := (hg x).2 y (by rw [hxy]; exact (hg y).1)
          have h2 : y ≤ x := (hg y).2 x (by rw [← hxy]; exact (hg x).1)
          exact le_antisymm h1 h2
        have hle : Cardinal.mk ℝ ≤ Cardinal.mk ↥B := Cardinal.mk_le_of_injective hinj
        rw [Cardinal.mk_real] at hle
        exact absurd hle (not_le.2 hlt)
      obtain ⟨x0, hx0⟩ := hcov
      obtain ⟨q, hq⟩ := exists_rat_gt x0
      have hWo := sorgenfreyBase_isOpen_aux hq
      unfold IsBase at hB
      obtain ⟨-, hcov'⟩ := hB
      obtain ⟨A, hAB, hWeq⟩ := hcov' _ hWo ⟨(x0 : SorgenfreyLine), ⟨le_rfl, hq⟩⟩
      have hx0A : (x0 : SorgenfreyLine) ∈ ⋃₀ A := by
        rw [← hWeq]; exact ⟨le_rfl, hq⟩
      obtain ⟨V, hVA, hxV⟩ := hx0A
      have hVW : ∀ z ∈ V, x0 ≤ (z : ℝ) := fun z hz => by
        have hz' : z ∈ ⋃₀ A := ⟨V, hVA, hz⟩
        rw [← hWeq] at hz'
        exact hz'.1
      exact hx0 ⟨V, hAB hVA, hxV, hVW⟩
    exact le_csInf ⟨_, _, isBase_isOpen, rfl⟩ (by
      rintro κ ⟨B, hB, rfl⟩
      exact key B hB)

end Engelking
