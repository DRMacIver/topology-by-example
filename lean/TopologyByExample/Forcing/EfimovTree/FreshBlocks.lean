/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.LimitCase
public import TopologyByExample.Forcing.EfimovTree.SuccCase
import TopologyByExample.Forcing.EfimovTree.Initials

/-!
# Fresh Cohen blocks along a branch

For each family of finite subsets of a countable ordinal, we need splitting at all
sufficiently late nodes of a branch. If the levels increase cofinally, the whole
family will be present when the splitting reals are added. If the levels are eventually
constant, the family may come from the very same Cohen stage. In that case countably
many short decisions for the whole family leave every sufficiently late block free.
The bound works simultaneously for all images of the family by old relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The constant filtration of a countable set. -/
theorem CountableFiltration.constant {N : Set ZFSet.{u}} [TransitiveModel N]
    {X : ZFSet.{u}} (hX : X ∈ N) (hc : IsCountableIn N X) :
    CountableFiltration N (fun _ ↦ X) :=
  ⟨hX, fun _ _ ↦ ⟨hX, hc, fun _ h ↦ h⟩, ⟨fun _ p ↦ p = p, fun _ _ ↦ by tvdef,
    fun _ _ _ hp ↦ iff_of_true rfl hp⟩, fun _ _ h0 _ _ hp ↦ ⟨_, h0, hp⟩⟩

namespace EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {I d c α γ s b θ : ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)

private theorem fin_mono (hθ : θ ∈ aleph1In M.carrier) (hb : b ∈ aleph1In M.carrier)
    (hθb : θ ∈ b) : finSubsetsIn M.carrier θ ⊆ finSubsetsIn M.carrier b := by
  intro L hL
  obtain ⟨h, hf⟩ := (mem_finSubsetsIn_iff (trans aleph1In_mem hθ)).mp hL
  exact (mem_finSubsetsIn_iff (trans aleph1In_mem hb)).mpr
    ⟨fun _ hx ↦ (isOrdinal_aleph1In.mem hb).isTransitive _ hθb (h hx), hf⟩

/-- For a countable set of codes, all images by old relations into the finite tests
below a cut split at all sufficiently late nodes of the branch. -/
def SplitsEventually (_ : IsGeneric (B.poset B.index_top) G) (N : Set ZFSet.{u})
    (I d c s : ZFSet.{u}) : Prop :=
  ∀ θ ∈ aleph1In M.carrier, ∀ X ∈ M.carrier, IsCountableIn M.carrier X → ∀ J ∈ N, J ⊆ X →
    ∃ δ ∈ aleph1In M.carrier, θ ∈ δ ∧ ∀ b ∈ aleph1In M.carrier, δ ∈ b →
      ∀ r ∈ M.carrier, Splits M I d c (gs (G := G) B.index_top) (s ∩ b) b
        (fun L ↦ L ∈ finSubsetsIn M.carrier θ ∧ ∃ p ∈ J, ZFSet.pair p L ∈ r)

/-- For cofinal levels the whole countable family is eventually present. -/
theorem splitsEventually_cofinal (hM : IsNodeModel hG I d c)
    (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hs : s ∈ St hG B.index_top)
    (hearly : ∀ x ∈ aleph1In M.carrier, ∃ ρ ∈ α, HasLevel hG ρ (s ∩ x))
    (hcof : ∀ β ∈ α, ∃ x ∈ aleph1In M.carrier, ∀ ρ ∈ α, HasLevel hG ρ (s ∩ x) → β ∈ ρ) :
    SplitsEventually hG (St hG (B.index_lt hα)) I d c s := by
  obtain ⟨φ, hφ, hdom, hm⟩ := exists_initial_family (aleph1_st hG B.index_top)
    (ground_subset hG B.index_top aleph1In_mem) (fun _ h ↦ h) hs
  have hi := B.index_lt hα
  have hF : Cofinal hG φ α := by
    intro β hβ
    obtain ⟨x, hx, h⟩ := hcof β hβ
    obtain ⟨ρ, hρ, hρx⟩ := hearly x hx
    exact ⟨x, _, x, hm x hx, ρ, hρ, hρx,
      B.subset_of_mem (B.index_of_mem hi hρ) (h ρ hρ hρx)⟩
  obtain ⟨ζ, hζ, -⟩ := hearly ∅ zero_mem_aleph1
  intro θ hθ X hX hXc J hJ hJX
  obtain ⟨D, -, hD, hd⟩ := exists_club_initial hG hφ hα hl ⟨ζ, hζ⟩ hF
    (CountableFiltration.constant hX hXc) hJ
  have hD := (isClubIn_congr (aleph1_st hG B.index_top)).mp hD
  obtain ⟨δ, hδ, hθδ⟩ := hD.2.1 θ hθ
  have hδO := hD.1 hδ
  refine ⟨δ, hδO, hθδ, fun b hb hδb r hr ↦ ?_⟩
  obtain ⟨ρ, hρ, hρb⟩ := hearly b hb
  have hρi := B.index_of_mem hi hρ
  have hJρ := hd δ hδ ρ hρi (B.subset_of_mem hi hρ) fun w hw t a hmem ρ' hρ' hlev ↦ by
    rcases ((B.index_ordinal hi).mem hρ').mem_trichotomous (B.index_ordinal hρi) with h | rfl | h
    · exact B.subset_of_mem hρi h
    · exact fun _ h ↦ h
    have hwb := (isOrdinal_aleph1In.mem hb).isTransitive _ hδb hw
    exact (not_covered_initial hG hφ (s := s) (by rw [hdom]; exact hm) hb
      ⟨w, hwb, t, a, hmem, ρ, B.index_subset hi hρ, ρ', B.index_subset hi hρ',
        by rw [inter_eq_self zfInter_subset_right]; exact hρb, hlev, h⟩).elim
  have he : X ∩ J = J := ZFSet.ext fun _ ↦
    ZFSet.mem_inter.trans ⟨And.right, fun h ↦ ⟨hJX h, h⟩⟩
  rw [he] at hJρ
  have hr' := ground_subset hG hρi hr
  have hθ' := ground_subset hG hρi (finSubsetsIn_mem (trans aleph1In_mem hθ))
  refine splits_of_definable hG hM (B.index_subset hi hρ) hb zfInter_subset_right hρb ?_
    fun L hL ↦ fin_mono hθ hb ((isOrdinal_aleph1In.mem hb).isTransitive _ hδb hθδ) hL.1
  generalize finSubsetsIn M.carrier θ = T at *
  tvdef

/-- At a constant level, read a countable family off a bounded part of the Cohen
generic. Every sufficiently late block is disjoint from this part. -/
theorem splitsEventually_constant (hM : IsNodeModel hG I d c)
    (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hγ : γ ∈ aleph1In M.carrier)
    (hhigh : ∀ b ∈ aleph1In M.carrier, γ ∈ b → HasLevel hG α (s ∩ b)) :
    SplitsEventually hG (St hG (B.index_succ hα)) I d c s := by
  intro θ hθ X hX0 hXc J hJ hJX
  have hi := B.index_lt hα
  have hj := B.index_succ hα
  have hN := ground_subset hG hi
  have hN' := ground_subset hG hj
  have h1 := aleph1_st hG hi
  have h1' := aleph1_st hG hj
  have hO := aleph1In_mem (M := M.carrier)
  obtain ⟨H, hX, ⟨Hs, hHs, hHm⟩, hbit⟩ := hM.cohen α hα hl
  obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_trans hX0 omega_mem hO hXc
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  obtain ⟨Z, hZ, hZt⟩ := hX.exists_table_of_injection (hN hX0)
    (h1.symm ▸ show HasInjectionIn (St hG hi) X (aleph1In M.carrier) from
      ⟨f, hN hf, hff, hfi⟩) hJ
  have hZ' := hX.subset_model hZ
  have hH (p) (hp : p ∈ Hs) : p ∈ cohen M.carrier :=
    cohen_eq (M := M) h1 ▸ hX.subset p ((hHm p).mp hp)
  obtain ⟨D, -, hD, hd⟩ := exists_club_cohen (M := M) hN' h1'
    (CountableFiltration.constant hX0 hXc)
    hHs hH hJ (R := fun p L ↦ ZFSet.pair p L ∈ Z) (by tvdef) fun L hL ↦ by
      obtain ⟨p, hp, h⟩ := (hZt.mem_iff L (hJX hL)).mp hL
      exact ⟨p, (hHm p).mpr hp, h⟩
  have hD := (isClubIn_congr h1').mp hD
  obtain ⟨a, ha, hθa, hγa⟩ := exists_mem_aleph1In_above hθ hγ
  obtain ⟨x, hx, hax⟩ := hD.2.1 a ha
  have hxO := hD.1 hx
  have hθx := (isOrdinal_aleph1In.mem hxO).isTransitive _ hax hθa
  obtain ⟨C, -, hC, hc⟩ := hM.blocks.exists_club_iff
  obtain ⟨δ, hδ, hxδ⟩ := hC.2.1 x hxO
  have hδO := hC.1 hδ
  refine ⟨δ, hδO, (isOrdinal_aleph1In.mem hδO).isTransitive _ hxδ hθx,
    fun b hb hδb r hr ↦ ?_⟩
  have hb' := (isOrdinal_aleph1In.mem hb).isTransitive
  have hxb := hb' _ hδb hxδ
  have hγb := hb' _ (hb' _ hxb hax) hγa
  have hr' := hN hr
  have hX' := hN hX0
  have hθ' := hN (finSubsetsIn_mem (trans hO hθ))
  refine splits_of_rule hG hM hα hX hbit hb zfInter_subset_right (hhigh b hb hγb)
    (R := fun p L ↦ L ∈ finSubsetsIn M.carrier θ ∧ ∃ z ∈ X,
      ZFSet.pair p z ∈ Z ∧ ZFSet.pair z L ∈ r) ?_
    (fun L hL ↦ fin_mono hθ hb (hb' _ hxb hθx) hL.1) (fun L hL ↦ ?_) ?hpos
  · generalize finSubsetsIn M.carrier θ = T at *
    tvdef
  case hpos =>
    rintro L _ p hp ⟨hL, z, hz, h, hr⟩
    exact ⟨hL, z, (hZt.mem_iff z hz).mpr ⟨p, hp, h⟩, hr⟩
  obtain ⟨hL, z, hz, hrL⟩ := hL
  obtain ⟨p, hp, h, hs⟩ := hd x hx z (hJX hz) hz
  refine ⟨p, (hHm p).mp hp, ⟨hL, z, hJX hz, h, hrL⟩, fun m hm j _ hpj ↦ ?_⟩
  have hbδ := (hc δ hδ b hb m (natural_mem_slot hm)).mp
    ((isOrdinal_aleph1In.mem hδO).isTransitive _ hxδ (hs _ j hpj))
  exact ZFSet.mem_irrefl _ (hb' _ hδb hbδ)

end EfimovTree

end TopologyByExample.Forcing
