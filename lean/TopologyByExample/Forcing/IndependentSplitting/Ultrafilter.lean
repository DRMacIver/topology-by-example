/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Covering
public import TopologyByExample.Forcing.TowerQSet.Ultrafilter
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PPoint.Recursion
import all TopologyByExample.Forcing.PPoint.CH
import all TopologyByExample.Forcing.TowerQSet.Ultrafilter
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Ultrafilters which avoid given sets

Under the continuum hypothesis a decreasing sequence of sets of natural numbers of length `ω₁`
which generates an ultrafilter can be built so that its member at `δ` avoids a given set `E_δ`,
unless a finite intersection of earlier members is almost contained in `E_δ`.

The main result is `exists_ultraBase`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {E T K U e α : ZFSet.{u}}

/-- The set `U` is a base of a nonprincipal ultrafilter of the model. -/
structure IsUltraBase (N : Set ZFSet.{u}) (U : ZFSet.{u}) : Prop where
  nonempty : ∃ D, D ∈ U
  infinite : ∀ D ∈ U, IsInfiniteSubOmega D
  directed : ∀ D ∈ U, ∀ D' ∈ U, ∃ E ∈ U, E ⊆ D ∧ E ⊆ D'
  decides : ∀ X ∈ N, ∃ D ∈ U, (∀ k ∈ D, k ∈ X) ∨ ∀ k ∈ D, k ∉ X

theorem IsUltraBase.exists_finite {N : Set ZFSet.{u}} (hU : IsUltraBase N U)
    {s : Set ZFSet.{u}} (hs : s.Finite) {f : ZFSet.{u} → ZFSet.{u}} (h : ∀ x ∈ s, f x ∈ U) :
    ∃ D ∈ U, ∀ x ∈ s, D ⊆ f x := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact let ⟨D, hD⟩ := hU.nonempty; ⟨D, hD, fun x hx ↦ hx.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨D, hD, h1⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨E, hE, h2, h3⟩ := hU.directed D hD _ (h a (.inl rfl))
    refine ⟨E, hE, fun x hx ↦ ?_⟩
    rcases hx with rfl | hx
    exacts [h3, h2.trans (h1 x hx)]

/-- A countable family of sets has an infinite pseudointersection inside `K` if finite
intersections meet `K` in infinite sets. -/
theorem exists_pseudointersection (hα : α ∈ aleph1In N) (hT : T ∈ N) (hK : K ∈ N)
    (h : ∀ L ∈ b3FinSubsetsIn N (aleph1In N), L ⊆ α → ∀ m ∈ ZFSet.omega.{u},
      ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ K ∧ ∀ ξ ∈ L, ∀ B ∈ powersetIn N ZFSet.omega.{u},
        ZFSet.pair ξ B ∈ T → j ∈ B) :
    ∃ S ∈ N, IsInfiniteSubOmega S ∧ S ⊆ K ∧ ∀ ξ ∈ α, ∀ B ∈ powersetIn N ZFSet.omega.{u},
      ZFSet.pair ξ B ∈ T → AlmostSubset S B := by
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have hPw := powersetIn_mem hw
  have hαN := trans hO hα
  obtain ⟨c, hc, hcf, hci⟩ := isCountableIn_of_mem_aleph1In hα
  have hcF := isFunction_of_isFunc hcf
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (I := ZFSet.omega)
    (B := ZFSet.omega) (P := fun n j ↦ n ∈ j ∧ j ∈ K ∧ ∀ ξ ∈ α, ∀ m ∈ n, ZFSet.pair ξ m ∈ c →
      ∀ B ∈ powersetIn N ZFSet.omega.{u}, ZFSet.pair ξ B ∈ T → j ∈ B) hw hw (by tvdef)
    fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hfin : {ξ | ∃ m ∈ zfNat n, ZFSet.pair ξ m ∈ c}.Finite := by
        refine Set.Finite.of_finite_image (f := fun ξ ↦ apply c ξ)
          (((Set.finite_lt_nat n).image zfNat).subset ?_) fun a ha b hb hab ↦ ?_
        · rintro _ ⟨ξ, ⟨m, hm, hp⟩, rfl⟩
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hm)
          exact ⟨k, zfNat_mem_iff.mp hm, (apply_eq_of_mem hcF hp).symm⟩
        · obtain ⟨m, hm, ha⟩ := ha
          obtain ⟨m', hm', hb⟩ := hb
          have hab : apply c a = apply c b := hab
          rw [apply_eq_of_mem hcF ha, apply_eq_of_mem hcF hb] at hab
          subst hab
          exact hci a (ZFSet.pair_mem_prod.mp (hcf.1 ha)).1 b
            (ZFSet.pair_mem_prod.mp (hcf.1 hb)).1 m (ZFSet.pair_mem_prod.mp (hcf.1 ha)).2 ha hb
      have hsub : ∀ ξ ∈ {ξ | ∃ m ∈ zfNat n, ZFSet.pair ξ m ∈ c}, ξ ∈ α :=
        fun ξ ⟨m, _, hp⟩ ↦ (ZFSet.pair_mem_prod.mp (hcf.1 hp)).1
      obtain ⟨L, hL, hLm⟩ := exists_fin hO hfin fun ξ hξ ↦ mem_aleph1_trans (hsub ξ hξ) hα
      obtain ⟨j, hj, h1, h2, h3⟩ := h L hL (fun ξ hξ ↦ hsub ξ ((hLm ξ).mp hξ)) _ hn
      exact ⟨j, hj, h1, h2, fun ξ _ m hm hp ↦ h3 ξ ((hLm ξ).mpr ⟨m, hm, hp⟩)⟩
  have hfF := isFunction_of_isFunc hff
  have hfp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply f n) ∈ f :=
    pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hn)
  have hS {j : ZFSet.{u}} : j ∈ ZFSet.sep (fun j ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n j ∈ f)
      ZFSet.omega ↔ ∃ n ∈ ZFSet.omega.{u}, j = apply f n := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, n, hn, h⟩ ↦ ⟨n, hn, (apply_eq_of_mem hfF h).symm⟩, ?_⟩
    rintro ⟨n, hn, rfl⟩
    exact ⟨apply_mem_codomain hff hn, n, hn, hfp hn⟩
  refine ⟨_, sep_mem_of_definable (by tvdef) hw, ⟨ZFSet.sep_subset, fun n hn ↦
    ⟨_, hS.mpr ⟨n, hn, rfl⟩, (hfs n hn).1⟩⟩, fun j hj ↦ ?_, fun ξ hξ B hB hp ↦ ?_⟩
  · obtain ⟨n, hn, rfl⟩ := hS.mp hj
    exact (hfs n hn).2.1
  · have hm := apply_mem_codomain hcf hξ
    have hmp : ZFSet.pair ξ (apply c ξ) ∈ c :=
      pair_apply_mem hcF ((dom_eq_of_isFunc hcf).symm ▸ hξ)
    obtain ⟨k, hk⟩ := mem_omega_iff.mp hm
    obtain ⟨b, hb⟩ : ∃ b : ℕ, ∀ n ≤ k, apply f (zfNat n) ⊆ zfNat b := by
      have h1 (n : ℕ) : ∃ b : ℕ, apply f (zfNat n) = zfNat b :=
        mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega n))
      choose g hg using h1
      refine ⟨(Finset.range (k + 1)).sup g, fun n hn ↦ ?_⟩
      rw [hg n]
      exact zfNat_subset_iff.mpr (Finset.le_sup (f := g) (Finset.mem_range.mpr (by lia)))
    refine ⟨zfNat b, zfNat_mem_omega b, fun j hj hbj ↦ ?_⟩
    obtain ⟨n, hn, rfl⟩ := hS.mp hj
    refine (hfs n hn).2.2 ξ hξ _ ?_ hmp B hB hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [hk]
    refine zfNat_mem_iff.mpr ?_
    by_contra hle
    exact ZFSet.mem_irrefl _ (hb n (by lia) hbj)

/-- The step of the construction. -/
private def Next (N : Set ZFSet.{u}) [TransitiveModel N] (e E α r Y : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega Y ∧
    (∀ β ∈ α, ∀ B ∈ powersetIn N ZFSet.omega.{u}, ZFSet.pair β B ∈ r → AlmostSubset Y B) ∧
    (∃ Z ∈ powersetIn N ZFSet.omega.{u}, ZFSet.pair α Z ∈ e ∧ ((∀ k ∈ Y, k ∈ Z) ∨
      ∀ k ∈ Y, k ∉ Z)) ∧
    ((∃ L ∈ b3FinSubsetsIn N (aleph1In N), L ⊆ α ∧ ∃ m ∈ ZFSet.omega.{u},
      ∀ j ∈ ZFSet.omega.{u}, m ∈ j → (∀ ξ ∈ L, ∀ B ∈ powersetIn N ZFSet.omega.{u},
        ZFSet.pair ξ B ∈ r → j ∈ B) → ZFSet.pair α j ∈ E) ∨ ∀ j ∈ Y, ZFSet.pair α j ∉ E)

private theorem next_def (he : e ∈ N) (hE : E ∈ N) : Definable3 N (Next N e E) := by
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have hP := powersetIn_mem hw
  have hF := b3FinSubsetsIn_mem hO
  unfold Next IsInfiniteSubOmega AlmostSubset
  tvdef

private theorem next_exists (hE : E ∈ N)
    (hf : ZFSet.IsFunc (aleph1In N) (powersetIn N ZFSet.omega) e) (hα : α ∈ aleph1In N)
    (hT : T ∈ N) (hTf : ZFSet.IsFunc α (powersetIn N ZFSet.omega) T)
    (hi : ∀ β ∈ α, IsInfiniteSubOmega (apply T β))
    (hm : ∀ γ ∈ α, ∀ β ∈ γ, AlmostSubset (apply T γ) (apply T β)) :
    ∃ Y ∈ powersetIn N ZFSet.omega, Next N e E α T Y := by
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have hαN := trans hO hα
  have hTF := isFunction_of_isFunc hTf
  -- finite intersections are infinite
  have hdir (s : Set ZFSet.{u}) (hs : s.Finite) (h : ∀ x ∈ s, x ∈ α) : ∀ m ∈ ZFSet.omega.{u},
      ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ∀ ξ ∈ s, j ∈ apply T ξ := by
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact fun m hm ↦ ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, fun x hx ↦ hx.elim⟩
    obtain ⟨μ, hμ, hmax⟩ := Set.exists_max_image s ZFSet.rank hs hne
    have hle : ∀ ξ ∈ s, AlmostSubset (apply T μ) (apply T ξ) := fun ξ hξ ↦ by
      have h1 := mem_aleph1_trans (h ξ hξ) hα
      rcases lt_trichotomy_aleph1 h1 (mem_aleph1_trans (h μ hμ) hα) with h2 | rfl | h2
      · exact hm μ (h μ hμ) ξ h2
      · exact .of_subset fun _ h ↦ h
      · exact ((hmax ξ hξ).not_gt (ZFSet.rank_lt_of_mem h2)).elim
    intro m hm'
    choose! b hb hbs using hle
    obtain ⟨c, hc⟩ : ∃ c : ℕ, m ∈ zfNat.{u} c ∧ ∀ ξ ∈ s, b ξ ⊆ zfNat c := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm'
      choose! g hg using fun ξ hξ ↦ mem_omega_iff.mp (hb ξ hξ)
      obtain ⟨c, hc⟩ := (hs.image g).bddAbove
      refine ⟨max c k + 1, zfNat_mem_iff.mpr (by lia), fun ξ hξ ↦ ?_⟩
      rw [hg ξ hξ]
      exact zfNat_subset_iff.mpr ((hc ⟨ξ, hξ, rfl⟩).trans (by lia))
    obtain ⟨j, hj, hcj⟩ := (hi μ (h μ hμ)).2 _ (zfNat_mem_omega c)
    have hjw := (hi μ (h μ hμ)).1 hj
    have hjt := (isOrdinal_omega.mem hjw).isTransitive
    refine ⟨j, hjw, hjt _ hcj hc.1, fun ξ hξ ↦ hbs ξ hξ j hj ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hjw
    obtain ⟨i, hi⟩ := mem_omega_iff.mp (hb ξ hξ)
    have := hc.2 ξ hξ
    rw [hi] at this ⊢
    exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp this).trans_lt (zfNat_mem_iff.mp hcj))
  -- a pseudointersection which avoids the given set if possible
  obtain ⟨S, hS, hSi, hSb, hSE⟩ : ∃ S ∈ N, IsInfiniteSubOmega S ∧ (∀ ξ ∈ α,
      ∀ B ∈ powersetIn N ZFSet.omega.{u}, ZFSet.pair ξ B ∈ T → AlmostSubset S B) ∧
      ((∃ L ∈ b3FinSubsetsIn N (aleph1In N), L ⊆ α ∧ ∃ m ∈ ZFSet.omega.{u},
        ∀ j ∈ ZFSet.omega.{u}, m ∈ j → (∀ ξ ∈ L, ∀ B ∈ powersetIn N ZFSet.omega.{u},
          ZFSet.pair ξ B ∈ T → j ∈ B) → ZFSet.pair α j ∈ E) ∨ ∀ j ∈ S, ZFSet.pair α j ∉ E) := by
    by_cases h : ∃ L ∈ b3FinSubsetsIn N (aleph1In N), L ⊆ α ∧ ∃ m ∈ ZFSet.omega.{u},
        ∀ j ∈ ZFSet.omega.{u}, m ∈ j → (∀ ξ ∈ L, ∀ B ∈ powersetIn N ZFSet.omega.{u},
          ZFSet.pair ξ B ∈ T → j ∈ B) → ZFSet.pair α j ∈ E
    · obtain ⟨S, h1, h2, -, h3⟩ := exists_pseudointersection hα hT hw fun L hL hLα m hm' ↦ by
        obtain ⟨j, hj, h1, h2⟩ := hdir _ (finite_of_mem_fin hO hL) (fun x hx ↦ hLα hx) m hm'
        exact ⟨j, hj, h1, hj, fun ξ hξ B _ hp ↦ apply_eq_of_mem hTF hp ▸ h2 ξ hξ⟩
      exact ⟨S, h1, h2, h3, .inl h⟩
    · push Not at h
      obtain ⟨S, h1, h2, h3, h4⟩ := exists_pseudointersection hα hT
        (K := ZFSet.sep (fun j ↦ ZFSet.pair α j ∉ E) ZFSet.omega)
        (sep_mem_of_definable (by tvdef) hw) fun L hL hLα m hm' ↦ by
          obtain ⟨j, hj, h1, h2, h3⟩ := h L hL hLα m hm'
          exact ⟨j, hj, h1, ZFSet.mem_sep.mpr ⟨hj, h3⟩, h2⟩
      exact ⟨S, h1, h2, h4, .inr fun j hj ↦ (ZFSet.mem_sep.mp (h3 hj)).2⟩
  obtain ⟨hZ, -⟩ := (mem_powersetIn hw).mp (apply_mem_codomain hf hα)
  obtain ⟨Y, hY, hYi, hYS, hYd⟩ := PPointConstruction.decide_subset hS hSi hZ
  exact ⟨Y, (mem_powersetIn hw).mpr ⟨hY, hYi.1⟩, hYi, fun β hβ B hB hp ↦
    (AlmostSubset.of_subset hYS).trans (hSb β hβ B hB hp) hYi.1, ⟨_, apply_mem_codomain hf hα,
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hα), hYd⟩,
    hSE.imp_right fun h j hj ↦ h j (hYS hj)⟩

/-- Under the continuum hypothesis there is a sequence of members of an ultrafilter whose member at
`δ` avoids the section of `E` at `δ`, unless a finite intersection of earlier members is almost
contained in the section. -/
theorem exists_ultraBase (hCH : CHIn N) (hE : E ∈ N) : ∃ U ∈ N, IsUltraBase N U ∧ ∃ T ∈ N,
    (∀ α ∈ aleph1In N, apply T α ∈ U) ∧ (∀ α ∈ aleph1In N, ∀ j, j ∈ apply T α ↔
      ∃ B ∈ powersetIn N ZFSet.omega.{u}, ZFSet.pair α B ∈ T ∧ j ∈ B) ∧ ∀ α ∈ aleph1In N,
      (∃ L ∈ b3FinSubsetsIn N (aleph1In N), L ⊆ α ∧ ∃ m ∈ ZFSet.omega.{u},
        ∀ j ∈ ZFSet.omega.{u}, m ∈ j → (∀ ξ ∈ L, j ∈ apply T ξ) → ZFSet.pair α j ∈ E) ∨
      ∀ j ∈ apply T α, ZFSet.pair α j ∉ E := by
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn hw).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  obtain ⟨e, he, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn (powersetIn_mem hw) hO h0 hCH
  obtain ⟨T, hT, hTf, hrec⟩ := exists_recursion_of_definable hO isOrdinal_aleph1In
    (powersetIn_mem hw) h0 (next_def he hE)
  have hTF := isFunction_of_isFunc hTf
  have hTp {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ZFSet.pair α (apply T α) ∈ T :=
    pair_apply_mem hTF ((dom_eq_of_isFunc hTf).symm ▸ hα)
  have hn (α : ZFSet.{u}) : α ∈ aleph1In N → Next N e E α (restrict T α) (apply T α) := by
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      have hsub : α ⊆ aleph1In N := fun x hx ↦ mem_aleph1_trans hx hα
      have heq (β) (hβ : β ∈ α) : apply (restrict T α) β = apply T β :=
        apply_restrict hTF ((dom_eq_of_isFunc hTf).symm ▸ hsub hβ) hβ
      refine hrec _ hα (next_exists hE hf hα (restrict_mem hT (trans hO hα))
        (PPointConstruction.restrict_function hTf hsub) (fun β hβ ↦ ?_) fun γ hγ β hβ ↦ ?_)
      · rw [heq β hβ]
        exact (ih β hβ (hsub hβ)).1
      · have hβ' := mem_aleph1In_trans hα hβ hγ
        rw [heq γ hγ, heq β hβ']
        exact (ih γ hγ (hsub hγ)).2.1 β hβ _ (apply_mem_codomain hTf (hsub hβ'))
          (pair_mem_restrict.mpr ⟨hTp (hsub hβ'), hβ⟩)
  obtain ⟨U, hU, hTU, hUi, hUd⟩ := Tower.exists_generated hT hTf (fun α hα ↦ (hn α hα).1)
    fun α hα β hβ ↦ by
      have hβ' := mem_aleph1_trans hβ hα
      exact (hn α hα).2.1 β hβ _ (apply_mem_codomain hTf hβ')
        (pair_mem_restrict.mpr ⟨hTp hβ', hβ⟩)
  refine ⟨U, hU, ⟨⟨_, hTU _ zero_mem_aleph1⟩, fun D hD ↦ ⟨(hUi D hD).1, fun m hm ↦ ?_⟩, hUd,
    fun X hX ↦ ?_⟩, T, hT, hTU, fun α hα j ↦ ⟨fun h ↦ ⟨_, apply_mem_codomain hTf hα, hTp hα, h⟩,
      fun ⟨B, _, hp, h⟩ ↦ apply_eq_of_mem hTF hp ▸ h⟩, fun α hα ↦ ?_⟩
  · obtain ⟨j, -, h1, h2⟩ := (hUi D hD).2 m hm
    exact ⟨j, h2, h1⟩
  · obtain ⟨α, hα, hp⟩ := hs (X ∩ ZFSet.omega) ((mem_powersetIn hw).mpr ⟨inter_mem hX hw,
      fun x hx ↦ (ZFSet.mem_inter.mp hx).2⟩)
    obtain ⟨h1, -, ⟨Z, -, hZ, h⟩, -⟩ := hn α hα
    obtain rfl := (isFunction_of_isFunc hf).2 α _ _ hZ hp
    exact ⟨_, hTU α hα, h.imp (fun h k hk ↦ (ZFSet.mem_inter.mp (h k hk)).1)
      fun h k hk hX ↦ h k hk (ZFSet.mem_inter.mpr ⟨hX, h1.1 hk⟩)⟩
  · refine (hn α hα).2.2.2.imp_left fun ⟨L, hL, hLα, m, hm, h⟩ ↦ ⟨L, hL, hLα, m, hm,
      fun j hj hmj hjL ↦ h j hj hmj fun ξ hξ B _ hp ↦ ?_⟩
    exact apply_eq_of_mem hTF (pair_mem_restrict.mp hp).1 ▸ hjL ξ hξ

end TopologyByExample.IndependentSplitting
