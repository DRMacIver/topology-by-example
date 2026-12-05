import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_2.I1_2_2

open Set Topology

namespace Engelking

universe u

/-- The identity map from the reals to the Sorgenfrey line (the two have the same points). -/
private def toSorg (t : ℝ) : SorgenfreyLine := t

/-- For `x < q` with `q` rational, the interval `[x, q[` is an open neighbourhood of `x` in the
Sorgenfrey line. -/
private theorem sorg_Ico_isNbhd (x : ℝ) (q : ℚ) (hxq : x < q) :
    @IsNbhd SorgenfreyLine _ (toSorg x) (@Ico ℝ _ x (q : ℝ)) :=
  ⟨sorgenfreyBase_isOpen_aux hxq, (left_mem_Ico.2 hxq : x ∈ @Ico ℝ _ x (q : ℝ))⟩

/-- Engelking 3.1.D.sorgenfrey-nw. The network weight of the Sorgenfrey line is the continuum. -/
theorem sorgenfreyLine_networkWeight :
    networkWeight SorgenfreyLine = Cardinal.continuum := by
  apply le_antisymm
  · rw [← weight_sorgenfreyLine_eq_continuum]
    exact networkWeight_le_weight
  · obtain ⟨𝒩, hN, hmk⟩ := exists_isNetwork_mk_eq_networkWeight (X := SorgenfreyLine)
    rw [← hmk]
    choose g hg using fun x : ℝ => exists_rat_gt x
    have hnet : ∀ x : ℝ, ∃ M : Set SorgenfreyLine, M ∈ 𝒩 ∧ toSorg x ∈ M ∧
        M ⊆ (Ico x (g x : ℝ) : Set ℝ) := fun x => by
      obtain ⟨M, hM, hxM, hMsub⟩ := hN (toSorg x) _ (sorg_Ico_isNbhd x (g x) (hg x))
      exact ⟨M, hM, hxM, hMsub⟩
    choose M hMN hxM hMsub using hnet
    have hinj : Function.Injective (fun x : ℝ => (⟨M x, hMN x⟩ : ↥𝒩)) := by
      intro x y h
      have hxy : M x = M y := congrArg Subtype.val h
      have h1 : y ≤ x := (hMsub y (by rw [← hxy]; exact hxM x)).1
      have h2 : x ≤ y := (hMsub x (by rw [hxy]; exact hxM y)).1
      exact le_antisymm h2 h1
    calc Cardinal.continuum = Cardinal.mk ℝ := Cardinal.mk_real.symm
      _ ≤ Cardinal.mk ↥𝒩 := Cardinal.mk_le_of_injective hinj

/-- The complement of a point of the Sorgenfrey line is open: each point `y ≠ x` has a basic
neighbourhood `[y, r[` (with `r` rational) avoiding `x`. -/
private theorem sorg_isOpen_compl_singleton (x : ℝ) :
    IsOpen (({toSorg x} : Set SorgenfreyLine)ᶜ) := by
  rw [isOpen_iff_forall_mem_open]
  intro (y : ℝ) hy
  have hyx : y ≠ x := fun h => hy (Set.mem_singleton_iff.2 (congrArg toSorg h))
  rcases lt_or_gt_of_ne hyx with h | h
  · obtain ⟨r, hyr, hrx⟩ := exists_rat_btwn h
    refine ⟨(Ico y (r : ℝ) : Set ℝ), ?_, sorgenfreyBase_isOpen_aux hyr,
      (left_mem_Ico.2 hyr : y ∈ @Ico ℝ _ y (r : ℝ))⟩
    intro (w : ℝ) hw hwx
    have hwx' : w = x := Set.mem_singleton_iff.1 hwx
    obtain ⟨hw1, hw2⟩ := hw
    linarith
  · obtain ⟨r, hyr⟩ := exists_rat_gt y
    refine ⟨(Ico y (r : ℝ) : Set ℝ), ?_, sorgenfreyBase_isOpen_aux hyr,
      (left_mem_Ico.2 hyr : y ∈ @Ico ℝ _ y (r : ℝ))⟩
    intro (w : ℝ) hw hwx
    have hwx' : w = x := Set.mem_singleton_iff.1 hwx
    obtain ⟨hw1, hw2⟩ := hw
    linarith

/-- The Sorgenfrey line is a `T₁` space. -/
private instance sorgenfrey_t1 : T1Space SorgenfreyLine :=
  ⟨fun x => isOpen_compl_iff.1 (sorg_isOpen_compl_singleton (x : ℝ))⟩

/-- Engelking 3.1.D.sorgenfrey-nw. The density of the Sorgenfrey line is countable (`ℵ₀`). -/
theorem sorgenfreyLine_density :
    density SorgenfreyLine = Cardinal.aleph0 := by
  apply le_antisymm
  · refine (density_le_iff (X := SorgenfreyLine)).2
      ⟨Set.range (fun q : ℚ => toSorg (q : ℝ)), ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U hU hne
      obtain ⟨(x : ℝ), hx⟩ := hne
      obtain ⟨V, hVB, hxV, hVU⟩ :=
        (isBase_iff_forall_isNbhd.1 isBase_sorgenfreyBase).2 (toSorg x) U ⟨hU, hx⟩
      obtain ⟨a, q, -, rfl⟩ := hVB
      obtain ⟨hxa, hxq⟩ := hxV
      obtain ⟨r, hxr, hrq⟩ := exists_rat_btwn hxq
      exact ⟨toSorg (r : ℝ), hVU ⟨le_trans hxa hxr.le, hrq⟩, ⟨r, rfl⟩⟩
    · exact Cardinal.mk_le_aleph0_iff.2 (Set.countable_range _)
  · have : Infinite SorgenfreyLine := inferInstanceAs (Infinite ℝ)
    obtain ⟨A, hA, hmk⟩ := exists_dense_mk_eq_density (X := SorgenfreyLine)
    rw [← hmk]
    have hinf : A.Infinite := by
      intro hfin
      have hcl : IsClosed A := hfin.isClosed
      have huniv : A = univ := hcl.closure_eq.symm.trans (dense_iff_closure_eq_univ'.1 hA)
      have hfin' := hfin
      rw [huniv] at hfin'
      exact (Set.infinite_univ (α := SorgenfreyLine)) hfin'
    exact Cardinal.infinite_iff.1 (Set.infinite_coe_iff.2 hinf)

/-- Engelking 3.1.D.sorgenfrey-nw. For the Sorgenfrey line, the network weight is strictly greater
than the density, so the inequality `nw(X) ≤ d(X)` does not hold in general. -/
theorem sorgenfreyLine_density_lt_networkWeight :
    density SorgenfreyLine < networkWeight SorgenfreyLine := by
  rw [sorgenfreyLine_density, sorgenfreyLine_networkWeight]
  exact Cardinal.aleph0_lt_continuum

end Engelking
