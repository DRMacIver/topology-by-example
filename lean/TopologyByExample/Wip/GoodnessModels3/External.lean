/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GoodnessModels.Recursion
public import TopologyByExample.Wip.GoodnessModels3.Selection
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Consistency in a transitive model is absolute

Requirements in a transitive model are consistent in the model if and only if they are consistent.
For this let a finite cover of a set of natural numbers show that finitely many requirements are not
consistent, and let `m` be the number of its members. Each initial segment of the natural numbers
has a cover of this kind by `m` finite sets, which belongs to the model. The limit of a sequence of
such covers along an ultrafilter in the model is a cover in the model.

So the theorem on good proposals can be used for the construction of an ultrafilter in the model.

* `consistent_of_conIn`, `conIn_of_consistent`: consistency is absolute;
* `isSafe_of_good`: a place at which the proposals are good is safe.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit IndependentSplitting

/-- The natural numbers in a set. -/
def nset (A : ZFSet.{u}) : Set ℕ := {n | zfNat n ∈ A}

/-- A finite set of natural numbers as a set of the universe of sets. -/
noncomputable def code (s : Finset ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ n ∈ s, x = zfNat n) ZFSet.omega

/-- The finite sets of natural numbers in a requirement. -/
def reqSet (S : ZFSet.{u}) : Set (Finset ℕ) := {s | code s ∈ S}

variable {s : Finset ℕ} {A B S R x : ZFSet.{u}}

theorem mem_code : x ∈ code s ↔ ∃ n ∈ s, x = zfNat n := by
  rw [code, ZFSet.mem_sep]
  exact ⟨fun h ↦ h.2, fun ⟨n, hn, h⟩ ↦ ⟨h ▸ zfNat_mem_omega n, n, hn, h⟩⟩

theorem zfNat_mem_code {n : ℕ} : zfNat n ∈ code.{u} s ↔ n ∈ s := by
  rw [mem_code]
  exact ⟨fun ⟨_, h, h'⟩ ↦ zfNat_injective h' ▸ h, fun h ↦ ⟨n, h, rfl⟩⟩

theorem code_mem_fins : code.{u} s ∈ fins ZFSet.omega := by
  refine mem_fins.mpr ⟨ZFSet.sep_subset, (s.finite_toSet.image zfNat).subset fun x hx ↦ ?_⟩
  obtain ⟨n, hn, rfl⟩ := mem_code.mp hx
  exact ⟨n, hn, rfl⟩

theorem exists_code {F : ZFSet.{u}} (hF : F ∈ fins ZFSet.omega) : ∃ s, code s = F := by
  obtain ⟨h1, h2⟩ := mem_fins.mp hF
  refine ⟨(h2.preimage zfNat_injective.injOn).toFinset, ZFSet.ext fun x ↦ ?_⟩
  rw [mem_code]
  constructor
  · rintro ⟨n, hn, rfl⟩
    simpa using hn
  · intro hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (h1 hx)
    exact ⟨n, by simpa using hx, rfl⟩

theorem meetsIn_iff (hS : S ⊆ fins ZFSet.omega) :
    MeetsIn S A ↔ Meets (reqSet S) (nset A) := by
  constructor
  · intro h k
    obtain ⟨F, hF, h1⟩ := h _ (zfNat_mem_omega k)
    obtain ⟨s, rfl⟩ := exists_code (hS hF)
    refine ⟨s, hF, fun n hn ↦ ?_⟩
    obtain ⟨h2, h3⟩ := h1 _ (zfNat_mem_code.mpr hn)
    exact ⟨h2, not_lt.mp fun h ↦ h3 (zfNat_mem_iff.mpr h)⟩
  · intro h k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨s, hs, h1⟩ := h k
    refine ⟨code s, hs, fun x hx ↦ ?_⟩
    obtain ⟨n, hn, rfl⟩ := mem_code.mp hx
    exact ⟨(h1 n hn).1, fun h ↦ (zfNat_mem_iff.mp h).not_ge (h1 n hn).2⟩

theorem exists_mem_fins {s : Set ZFSet.{u}} (hs : s.Finite) (h : ∀ x ∈ s, x ∈ A) :
    ∃ F ∈ fins A, ∀ x, x ∈ F ↔ x ∈ s := by
  have hm (x : ZFSet.{u}) : x ∈ ZFSet.sep (· ∈ s) A ↔ x ∈ s :=
    ZFSet.mem_sep.trans ⟨fun h ↦ h.2, fun h' ↦ ⟨h x h', h'⟩⟩
  exact ⟨_, mem_fins.mpr ⟨ZFSet.sep_subset, hs.subset fun x hx ↦ (hm x).mp hx⟩, hm⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Consistent requirements in the model are consistent in the model. -/
theorem conIn_of_consistent (hRs : R ⊆ powersetIn N (fins ZFSet.omega))
    (h : Consistent (nset '' {A | A ∈ B}) (reqSet '' {S | S ∈ R})) : ConIn N B R := by
  intro b hb hbB r hr hrR T hT hcov
  obtain ⟨_, ⟨t, ht, rfl⟩, h1⟩ := h (nset '' {A | A ∈ b}) (image_mono fun _ h ↦ hbB h)
    ((mem_fins.mp hb).2.image _) (reqSet '' {S | S ∈ r}) (image_mono fun _ h ↦ hrR h)
    ((mem_fins.mp hr).2.image _) (nset '' {t | t ∈ T}) ((mem_fins.mp hT).2.image _) fun n hn ↦ by
      obtain ⟨t, ht, h1⟩ := hcov _ (zfNat_mem_omega n) fun A hA ↦ hn _ ⟨A, hA, rfl⟩
      exact ⟨_, ⟨t, ht, rfl⟩, h1⟩
  exact ⟨t, ht, fun S hS ↦ (meetsIn_iff ((mem_powersetIn (fins_mem omega_mem)).mp
    (hRs (hrR hS))).2).mpr (h1 _ ⟨S, hS, rfl⟩)⟩

private theorem tail_mem {W : ZFSet.{u}} (hW : IsUltrafilterIn N W) (m : ℕ) :
    ZFSet.omega \ zfNat m ∈ W := by
  refine (hW.ultra _ (trans omega_mem (zfNat_mem_omega m)) (zfNat_subset_omega m)).resolve_left
    fun h ↦ ?_
  obtain ⟨j, -, h1, h2⟩ := hW.often _ h _ (zfNat_mem_omega m)
  exact ZFSet.mem_asymm h1 h2

/-- **Requirements which are consistent in the model are consistent.** -/
theorem consistent_of_conIn (hBs : B ⊆ powersetIn N ZFSet.omega)
    (hRs : R ⊆ powersetIn N (fins ZFSet.omega)) (h : ConIn N B R) :
    Consistent (nset '' {A | A ∈ B}) (reqSet '' {S | S ∈ R}) := by
  classical
  intro b hb hbf r hr hrf T hT hcov
  by_contra! hno
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hPN := sets_mem (N := N)
  have hSN := requirements_mem (N := N)
  have hfω : fins ZFSet.omega.{u} ∈ N := fins_mem hω
  -- the members of `B`, as a set of the model
  obtain ⟨b₀, hb₀, hb₀f, rfl⟩ := exists_subset_image_finite_and.mp ⟨b, hb, hbf, rfl⟩
  obtain ⟨b', hb', hbm⟩ := exists_mem_fins hb₀f fun x hx ↦ hBs (hb₀ hx)
  have hb'N := trans (fins_mem hPN) hb'
  let A₀ := ZFSet.sep (fun n ↦ ∀ A ∈ b', n ∈ A) ZFSet.omega
  have hA₀ : A₀ ∈ N := sep_mem_of_definable (by tvdef) hω
  -- a requirement and a bound for each member of the cover
  have : Finite T := hT.to_subtype
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin T
  have h1 (i : Fin m) : ∃ S ∈ R, ∃ k, ∀ s ∈ reqSet S, ∃ n ∈ s, ¬(n ∈ (e.symm i).val ∧ k ≤ n) := by
    obtain ⟨S', hS', h2⟩ := hno _ (e.symm i).property
    obtain ⟨S, hS, rfl⟩ := hr hS'
    simp only [Meets] at h2
    push Not at h2
    obtain ⟨k, hk⟩ := h2
    exact ⟨S, hS, k, fun s hs ↦ let ⟨n, hn, h3⟩ := hk s hs; ⟨n, hn, fun h ↦ (h3 h.1).not_ge h.2⟩⟩
  choose σ hσ k hk using h1
  obtain ⟨K, hK⟩ := (finite_range k).bddAbove
  have hσs (i : Fin m) := hRs (hσ i)
  have hσS {i : Fin m} : σ i ⊆ fins ZFSet.omega := ((mem_powersetIn hfω).mp (hσs i)).2
  have hmN : zfNat.{u} m ∈ N := trans hω (zfNat_mem_omega m)
  have hKN : zfNat.{u} K ∈ N := trans hω (zfNat_mem_omega K)
  have hωS := prod_mem hω hSN
  obtain ⟨g, hg, hgm⟩ := exists_mem_fins (A := ZFSet.prod ZFSet.omega (powersetIn N
    (fins ZFSet.omega))) (finite_range fun i : Fin m ↦ ZFSet.pair (zfNat.{u} i) (σ i)) (by
      rintro _ ⟨i, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, hσs i⟩)
  have hgN := trans (fins_mem hωS) hg
  have hωω := prod_mem hω hω
  have hFF : fins (ZFSet.prod ZFSet.omega.{u} ZFSet.omega) ∈ N := fins_mem hωω
  -- finite covers in the model
  let Q (n c : ZFSet.{u}) : Prop := (∀ j ∈ n, j ∈ A₀ → ∃ i ∈ zfNat.{u} m, ZFSet.pair j i ∈ c) ∧
    ∀ i ∈ zfNat.{u} m, ∀ S ∈ powersetIn N (fins ZFSet.omega), ZFSet.pair i S ∈ g → ∀ s ∈ S,
      s ⊆ n → ∃ j ∈ s, ZFSet.pair j i ∉ c ∨ j ∈ zfNat.{u} K
  have hQ : Definable2 N Q := by tvdef
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hω hFF hQ fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨c, hc, hcm⟩ := exists_mem_fins (A := ZFSet.prod ZFSet.omega.{u} ZFSet.omega)
      (s := (fun p : ℕ × Fin m ↦ ZFSet.pair (zfNat p.1) (zfNat p.2)) ''
        {p | p.1 < n ∧ p.1 ∈ (e.symm p.2).val})
      (Finite.image _ (((finite_Iio n).prod (finite_univ (α := Fin m))).subset
        (t := {p : ℕ × Fin m | p.1 < n ∧ p.1 ∈ (e.symm p.2).val})
        fun p hp ↦ mk_mem_prod hp.1 (mem_univ _))) (by
        rintro _ ⟨p, -, rfl⟩
        exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩)
    refine ⟨c, hc, fun j hj hjA ↦ ?_, fun i hi S hS hiS s hs hsn ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hjA).1
      obtain ⟨t, ht, hjt⟩ := hcov (a := j) (by
        rintro _ ⟨A, hA, rfl⟩
        exact (ZFSet.mem_sep.mp hjA).2 A ((hbm A).mpr hA))
      exact ⟨zfNat (e ⟨t, ht⟩), zfNat_mem_iff.mpr (e ⟨t, ht⟩).isLt, (hcm _).mpr
        ⟨(j, e ⟨t, ht⟩), ⟨zfNat_mem_iff.mp hj, by simpa using hjt⟩, rfl⟩⟩
    · obtain ⟨i, h2⟩ := (hgm _).mp hiS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨s, rfl⟩ := exists_code (hσS hs)
      obtain ⟨j, hj, h3⟩ := hk i s hs
      refine ⟨zfNat j, zfNat_mem_code.mpr hj, or_iff_not_imp_right.mpr fun h4 hjc ↦ h3 ?_⟩
      obtain ⟨⟨j', i'⟩, h5, h6⟩ := (hcm _).mp hjc
      obtain ⟨h7, h8⟩ := ZFSet.pair_inj.mp h6
      obtain rfl := zfNat_injective h7
      obtain rfl := Fin.ext (zfNat_injective h8)
      refine ⟨h5.2, (hK ⟨_, rfl⟩).trans (not_lt.mp fun h ↦ h4 (zfNat_mem_iff.mpr h))⟩
  have hfi := isFunction_of_isFunc hff
  have hfv {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply f n) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hn)
  -- the limit along an ultrafilter in the model
  obtain ⟨W, hW⟩ := exists_isUltrafilterIn (N := N)
  have hWN := hW.mem
  let E (j i : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n ↦ ∃ c ∈ fins (ZFSet.prod ZFSet.omega
    ZFSet.omega), ZFSet.pair n c ∈ f ∧ ZFSet.pair j i ∈ c) ZFSet.omega
  have hEm {j i n : ZFSet.{u}} : n ∈ E j i ↔ n ∈ ZFSet.omega ∧ ZFSet.pair j i ∈ apply f n := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun hn ↦ ⟨fun ⟨c, _, h2, h3⟩ ↦ apply_eq_of_mem hfi h2 ▸ h3, fun h ↦ ?_⟩
    exact ⟨_, (ZFSet.pair_mem_prod.mp (hff.1 (hfv hn))).2, hfv hn, h⟩
  have hEN {j i : ZFSet.{u}} (hj : j ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) : E j i ∈ N := by
    have h2 := trans hω hj
    have h3 := trans hω hi
    exact sep_mem_of_definable (by tvdef) hω
  let t (i : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun j ↦ ∃ E' ∈ powersetIn N ZFSet.omega,
    E' ∈ W ∧ ∀ n ∈ ZFSet.omega.{u}, n ∈ E' ↔ ∃ c ∈ fins (ZFSet.prod ZFSet.omega ZFSet.omega),
      ZFSet.pair n c ∈ f ∧ ZFSet.pair j i ∈ c) ZFSet.omega
  have htN {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) : t i ∈ N := by
    have h3 := trans hω hi
    exact sep_mem_of_definable (by tvdef) hω
  have htm {j i : ZFSet.{u}} (hj : j ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega) :
      j ∈ t i ↔ E j i ∈ W := by
    rw [ZFSet.mem_sep, and_iff_right hj]
    constructor
    · rintro ⟨E', hE', h2, h3⟩
      have : E j i = E' := by
        ext n
        rw [ZFSet.mem_sep]
        exact ⟨fun h ↦ (h3 n h.1).mpr h.2, fun h ↦
          have hn := ((mem_powersetIn hω).mp hE').2 h
          ⟨hn, (h3 n hn).mp h⟩⟩
      exact this ▸ h2
    · intro h2
      refine ⟨_, (mem_powersetIn hω).mpr ⟨hEN hj hi, ZFSet.sep_subset⟩, h2, fun n hn ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hn]
  obtain ⟨T', hT', hTm⟩ := exists_mem_fins (A := powersetIn N ZFSet.omega)
    (finite_range fun i : Fin m ↦ t (zfNat i)) (by
      rintro _ ⟨i, rfl⟩
      exact (mem_powersetIn hω).mpr ⟨htN (zfNat_mem_omega _), ZFSet.sep_subset⟩)
  obtain ⟨r', hr', hrm⟩ := exists_mem_fins (finite_range σ) (by
    rintro _ ⟨i, rfl⟩
    exact hσs i)
  obtain ⟨t', ht', hmeet⟩ := h b' hb' (fun x hx ↦ hb₀ ((hbm x).mp hx)) r' hr' (fun x hx ↦ by
    obtain ⟨i, rfl⟩ := (hrm x).mp hx
    exact hσ i) T' hT' fun j hj hjb ↦ by
      by_contra! hout
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨F, -, hFm⟩ := exists_mem_fins (A := W) ((finite_range fun i : Fin m ↦
        ZFSet.omega \ E (zfNat j) (zfNat i)).insert (ZFSet.omega \ zfNat (j + 1))) (by
          rintro _ (rfl | ⟨i, rfl⟩)
          · exact tail_mem hW _
          · refine (hW.ultra _ (hEN hj (zfNat_mem_omega _)) ZFSet.sep_subset).resolve_left
              fun h ↦ hout _ ((hTm _).mpr ⟨i, rfl⟩) ((htm hj (zfNat_mem_omega _)).mpr h))
      obtain ⟨n, hn, h2⟩ := exists_mem_all hW (b := F) (by
        refine ((finite_range fun i : Fin m ↦ ZFSet.omega \ E (zfNat j) (zfNat i)).insert
          (ZFSet.omega \ zfNat (j + 1))).subset fun x hx ↦ (hFm x).mp hx) fun x hx ↦ by
            rcases (hFm x).mp hx with rfl | ⟨i, rfl⟩
            · exact tail_mem hW _
            · exact (hW.ultra _ (hEN hj (zfNat_mem_omega _)) ZFSet.sep_subset).resolve_left
                fun h ↦ hout _ ((hTm _).mpr ⟨i, rfl⟩) ((htm hj (zfNat_mem_omega _)).mpr h)
      have h3 := (ZFSet.mem_sdiff.mp (h2 _ ((hFm _).mpr (.inl rfl)))).2
      have h4 : zfNat j ∈ n := by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        refine zfNat_mem_iff.mpr ?_
        by_contra h5
        exact h3 (zfNat_mem_iff.mpr (by omega))
      obtain ⟨i, hi, h5⟩ := (hfs n hn).1 _ h4 (ZFSet.mem_sep.mpr ⟨hj, hjb⟩)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (zfNat_subset_omega m hi)
      exact (ZFSet.mem_sdiff.mp (h2 _ ((hFm _).mpr (.inr ⟨⟨i, zfNat_mem_iff.mp hi⟩, rfl⟩)))).2
        (hEm.mpr ⟨hn, h5⟩)
  obtain ⟨i, rfl⟩ := (hTm _).mp ht'
  obtain ⟨s, hs, h2⟩ := hmeet (σ i) ((hrm _).mpr ⟨i, rfl⟩) _ (zfNat_mem_omega K)
  obtain ⟨s, rfl⟩ := exists_code (hσS hs)
  obtain ⟨l, hl⟩ := s.finite_toSet.bddAbove
  have hfin : (insert (ZFSet.omega \ zfNat (l + 1))
      ((fun j ↦ E (zfNat j) (zfNat i)) '' (s : Set ℕ))).Finite := (s.finite_toSet.image _).insert _
  have hin : ∀ x ∈ insert (ZFSet.omega \ zfNat (l + 1))
      ((fun j ↦ E (zfNat j) (zfNat i)) '' (s : Set ℕ)), x ∈ W := by
    rintro _ (rfl | ⟨j, hj, rfl⟩)
    · exact tail_mem hW _
    · exact (htm (zfNat_mem_omega _) (zfNat_mem_omega _)).mp (h2 _ (zfNat_mem_code.mpr hj)).1
  obtain ⟨F, hF, hFm⟩ := exists_mem_fins hfin hin
  obtain ⟨n, hn, h3⟩ := exists_mem_all hW (mem_fins.mp hF).2 (mem_fins.mp hF).1
  have h4 := (ZFSet.mem_sdiff.mp (h3 _ ((hFm _).mpr (.inl rfl)))).2
  obtain ⟨j, hj, h5⟩ := (hfs n hn).2 (zfNat i) (zfNat_mem_iff.mpr i.isLt) (σ i) (hσs i)
    ((hgm _).mpr ⟨i, rfl⟩) (code s) hs fun x hx ↦ by
      obtain ⟨j, hj, rfl⟩ := mem_code.mp hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have h5 : j ≤ l := hl hj
      refine zfNat_mem_iff.mpr ?_
      by_contra h6
      exact h4 (zfNat_mem_iff.mpr (by omega))
  obtain ⟨j', hj', rfl⟩ := mem_code.mp hj
  refine h5.elim (fun h5 ↦ h5 ?_) (h2 _ hj).2
  exact (hEm.mp (h3 _ ((hFm _).mpr (.inr ⟨j', hj', rfl⟩)))).2

/-- A place at which the proposals are good, together with all requirements from earlier places, is
safe. -/
theorem isSafe_of_good {Q at' rq ht δ : ZFSet.{u}} {ι P : Type*} {p : ZFSet.{u} → Proposal ι P}
    {w : ι → Set P} {hit : Set P} (hBs : B ⊆ powersetIn N ZFSet.omega)
    (hw : ∀ d ∈ Q, ZFSet.pair d δ ∈ at' → ∀ H, ∀ q ∈ p d H, ∀ y ∈ q.2, y ∉ w H)
    (hreq : ∀ d ∈ Q, ZFSet.pair d δ ∈ at' → ∀ S ∈ powersetIn N (fins ZFSet.omega),
      ZFSet.pair d S ∈ rq → ∃ H, reqSet S = Proposal.req (p d) H)
    (hreq' : ∀ d ∈ Q, ZFSet.pair d δ ∈ at' → ∀ H, ∃ S ∈ powersetIn N (fins ZFSet.omega),
      ZFSet.pair d S ∈ rq ∧ reqSet S = Proposal.req (p d) H)
    (hhit : ∀ d ∈ Q, ZFSet.pair d δ ∈ at' → ∀ S, ZFSet.pair d S ∈ ht →
      reqSet S = Proposal.hits hit (p d))
    (hgood : Proposal.Good (nset '' {A | A ∈ B})
      (reqSet '' {S | ∃ ξ ∈ δ, ∃ d ∈ Q, ZFSet.pair d ξ ∈ at' ∧
        (ZFSet.pair d S ∈ rq ∨ ZFSet.pair d S ∈ ht)})
      (p '' {d | d ∈ Q ∧ ZFSet.pair d δ ∈ at'}) w hit)
    (hht : ∀ d S, ZFSet.pair d S ∈ ht → S ∈ powersetIn N (fins ZFSet.omega)) :
    IsSafe N B Q at' rq ht δ := by
  intro F hF y₁ hy₁ y₂ hy₂ h1 h2 h3 h4 hcon
  have hys : y₁ ⊆ powersetIn N (fins ZFSet.omega) := fun S hS ↦ (h2 S hS).1
  have hcon' := consistent_of_conIn hBs hys hcon
  let E : Set ZFSet.{u} := {S | ∃ ξ ∈ δ, ∃ d ∈ Q, ZFSet.pair d ξ ∈ at' ∧
    (ZFSet.pair d S ∈ rq ∨ ZFSet.pair d S ∈ ht)}
  let R₀ := reqSet '' {S | S ∈ y₁ ∧ S ∈ E}
  let J := p '' {d | d ∈ F}
  have hJ : J ⊆ p '' {d | d ∈ Q ∧ ZFSet.pair d δ ∈ at'} := image_mono fun d hd ↦ h1 d hd
  have h5 : reqSet '' {S | S ∈ y₁} = R₀ ∪ Proposal.reqs J := by
    ext s
    constructor
    · rintro ⟨S, hS, rfl⟩
      rcases (h2 S hS).2 with h | ⟨d, hd, h⟩
      · exact .inl ⟨S, ⟨hS, h⟩, rfl⟩
      · obtain ⟨H, h6⟩ := hreq d (h1 d hd).1 (h1 d hd).2 S (h2 S hS).1 h
        exact .inr ⟨p d, ⟨d, hd, rfl⟩, H, h6⟩
    · rintro (⟨S, hS, rfl⟩ | ⟨_, ⟨d, hd, rfl⟩, H, rfl⟩)
      · exact ⟨S, hS.1, rfl⟩
      · obtain ⟨S, hS, h6, h7⟩ := hreq' d (h1 d hd).1 (h1 d hd).2 H
        exact ⟨S, h3 S hS d hd h6, h7⟩
  rw [h5] at hcon'
  have h6 : R₀ ⊆ reqSet '' E := image_mono fun S hS ↦ hS.2
  have h7 := Proposal.consistent_hits (hit := hit) (w := w) (by
    rintro _ ⟨d, hd, rfl⟩
    exact hw d (h1 d hd).1 (h1 d hd).2) (fun b hb hbf r hr hrf J' hJ' ↦ hgood b hb hbf r
      (hr.trans (union_subset_union h6 (Proposal.reqs_mono hJ))) hrf J' (hJ'.trans hJ)) hcon'
  refine conIn_of_consistent (fun S hS ↦ ?_) (h7.mono ?_)
  · rcases h4 S hS with h | ⟨d, -, h⟩
    exacts [hys h, hht d S h]
  · rintro _ ⟨S, hS, rfl⟩
    rcases h4 S hS with h | ⟨d, hd, h⟩
    · exact .inl (h5 ▸ ⟨S, h, rfl⟩)
    · exact .inr ⟨p d, ⟨d, hd, rfl⟩, (hhit d (h1 d hd).1 (h1 d hd).2 S h).symm⟩

end TopologyByExample.GoodnessModels
