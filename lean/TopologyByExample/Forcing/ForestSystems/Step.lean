/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Good
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# One step of a fusion

Let `p` be a system in the submodel `K`, and let `i` be a task. We continue the nodes of the level
`i + 1` of `p` which are good for this task by the systems which show this, and make the norms large
on the levels after it. The other nodes keep their norm.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R O F C G H L U W p p' q r E E₁ a a₁ b x θ K : ZFSet.{u}} {h i k l n : ℕ}
  {D : ZFSet.{u} → Prop}

/-- A system stronger than the result of grafting, with a node above the root of a grafted system,
is compatible with this system. -/
theorem exists_below_graft (hT : IsThinTree V T R) (hF : Grafts T R F h C D) (hG : IsGraft F h C G)
    (hr : r ∈ conds V T R) (hrG : Below r G) (hq : q ∈ C) (hqn : Nd q 0 E a)
    (hrn : Nd r k E₁ a₁) (ha : Above E a E₁ a₁) :
    ∃ r' ∈ conds V T R, Below r' r ∧ Below r' q := by
  have hTV := hT.mem
  have hGs := hG.isSys hF
  obtain ⟨r₁, hr₁, hr₁r, -, hr₁n, -, -⟩ := exists_part hT hr hrn
  have hr₁s := ((mem_conds hTV).mp hr₁).2
  obtain ⟨q', hq', m, hm⟩ := hG.exists_partBelow hF hr₁s (hr₁r.trans hrG)
  obtain ⟨E₂, a₂, hn₂, hp₂⟩ := hm m le_rfl
  have hroot : Above E₁ a₁ E₂ a₂ := by
    obtain ⟨E₃, a₃, hn₃, h₃⟩ := hr₁s.exists_pred (Nat.zero_le m) hn₂
    obtain ⟨E₀, a₀, -, h₀⟩ := hr₁s.root
    obtain ⟨rfl, rfl⟩ := h₀ _ _ hn₃
    obtain ⟨rfl, rfl⟩ := h₀ _ _ hr₁n
    exact h₃
  obtain ⟨l, F', b, hF', ht⟩ := hp₂.2 m le_rfl E₂ a₂ hn₂ .refl
  obtain ⟨E', a', hn', h'⟩ := (hF.sys q' hq').exists_pred (Nat.zero_le l) hF'
  have h₂ : Above E' a' E₂ a₂ := ⟨fun x hx ↦ ht.1 (h'.1 hx), fun x hx ↦
    (ht.2.2 x (hn'.inDom hx)).trans (h'.2 x hx)⟩
  have h₁ := ha.trans hroot
  obtain rfl := hF.apart q hq q' hq' E a E' a' hqn hn' fun x hx hx' ↦
    (h₁.2 x hx).symm.trans (h₂.2 x hx')
  obtain ⟨r₂, hr₂, hr₂r, -, -, -, h₃⟩ := exists_part hT hr₁ hn₂
  exact ⟨r₂, hr₂, hr₂r.trans hr₁r, h₃ _ hp₂⟩

/-- **One step of a fusion.** -/
theorem exists_step (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hW : IsSettledSet V T R K W) (hp : p ∈ K) (hpC : p ∈ conds V T R)
    (hn : NormFrom T R p (3 ^ (i + 1)) (i + 1)) (hx : x ∈ K) (hxT : x ∈ T) :
    ∃ L ∈ fin V (ZFSet.prod (fin V T) (fin V T)), ∃ H ∈ fin V (conds V T R),
      (∀ g ∈ H, ZFSet.pair (zfNat i) g ∈ W) ∧ (∀ E a, Nd p (i + 1) E a →
        (ZFSet.pair E a ∈ L ↔ Good V T R K W i (3 ^ i) p E a)) ∧
          ∃ p' ∈ K, IsStep V T R p i x L H p' := by
  have hTV := hT.mem
  have hC := conds_mem hTV hT.rel_mem
  have hK := hG.model
  obtain ⟨hpV, hps⟩ := (mem_conds hTV).mp hpC
  let ι := {z : ZFSet.{u} // ∃ E a, z = ZFSet.pair E a ∧ Nd p (i + 1) E a}
  have hι : Finite ι := (hps.level (i + 1)).to_subtype
  choose E a he hE using fun s : ι ↦ s.property
  have hnd {E' a'} (h : Nd p (i + 1) E' a') : ∃ s : ι, E s = E' ∧ a s = a' := by
    let s : ι := ⟨_, E', a', rfl, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (he s)
    exact ⟨s, h1.symm, h2.symm⟩
  -- the systems which continue the nodes
  have hbase (s : ι) : ∃ u ∈ conds V T R, ∃ m, Below u p ∧ Nd u m (E s) (a s) ∧
      ∃ U ∈ fin V (conds V T R), (∀ g ∈ U, ZFSet.pair (zfNat i) g ∈ W) ∧
        (Good V T R K W i (3 ^ i) p (E s) (a s) → NormFrom T R u (3 ^ i) m ∧
          ∀ r ∈ conds V T R, Below r u → Compat V T R r U) ∧
        (¬ Good V T R K W i (3 ^ i) p (E s) (a s) → NormFrom T R u (3 ^ (i + 1)) m) := by
    by_cases hg : Good V T R K W i (3 ^ i) p (E s) (a s)
    · obtain ⟨q, hqK, U, hU, hUW, h⟩ := hg
      exact ⟨q, h.mem, 0, h.below, h.root, U, hU, hUW, fun _ ↦ ⟨h.norm, h.predense⟩,
        fun h' ↦ (h' ⟨q, hqK, U, hU, hUW, h⟩).elim⟩
    · exact ⟨p, hpC, i + 1, .refl, hE s, ∅, (mem_fin hC).mpr ⟨ZFSet.empty_subset _, by simp⟩,
        fun g hg ↦ (ZFSet.notMem_empty g hg).elim, fun h ↦ (hg h).elim, fun _ ↦ hn⟩
  choose u hu m hup hum U hU hUW hug hub using hbase
  have hus s := ((mem_conds hTV).mp (hu s)).2
  -- one countable set for all of them
  have hxV := TransitiveModel.trans hTV hxT
  obtain ⟨Dx, hDx, hDxc, hxD, hDxT, hDxd⟩ := hT.exists_down (X := {x}) (singleton_mem hxV)
    (isCountableIn_of_finite (singleton_mem hxV) (by simp))
      fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hxT
  obtain ⟨D, hD, hDs⟩ := exists_cone hTV (D := fun o : Option (Option ι) ↦
    o.elim Dx fun o ↦ o.elim (dm T p) fun s ↦ dm T (u s)) (by
      rintro (_ | _ | s)
      exacts [⟨hDx, hDxc, hDxT, hDxd⟩, isCone_dm hTV hpC, isCone_dm hTV (hu s)])
  have hDp y (hy : InDom p y) : y ∈ D := hDs (some none) ((mem_dm hps).mpr hy)
  have hDu s y (hy : InDom (u s) y) : y ∈ D := hDs (some (some s)) ((mem_dm (hus s)).mpr hy)
  have hDx : x ∈ D := hDs none (hxD (ZFSet.mem_singleton.mpr rfl))
  choose l hl' hl using fun s ↦ (hus s).exists_normFrom (3 ^ (i + 2)) 0
  have hU0 (E : ZFSet.{u}) : E ∪ ∅ = E := ZFSet.ext fun x ↦ ZFSet.mem_union.trans
    (or_iff_left (ZFSet.notMem_empty x))
  have hsk {i k j : ℕ} (hj : 1 ≤ j) : k ≤ skip i k j := by
    unfold skip
    split_ifs <;> omega
  have hsk' {i k : ℕ} (j : ℕ) : i ≤ skip i k j := (Nat.le_add_right i j).trans le_skip
  have hfill (s : ι) : ∃ t ∈ conds V T R, Below t (u s) ∧ (∀ x, InDom t x ↔ x ∈ D) ∧
      Nd t 0 (E s) (a s) ∧ (∀ n, NormFrom T R (u s) n (m s) → NormFrom T R t n 0) ∧
        NormFrom T R t (3 ^ (i + 2)) 1 ∧ ∀ E a, Nd t 1 E a → x ∈ E := by
    obtain ⟨t, ht, h1, h2, h3, h4, -, -⟩ := exists_fill (e₀ := ∅) hT (hu s) (hum s) hD (hDu s)
      (by simp) (ZFSet.empty_subset _) (fun x hx ↦ (ZFSet.notMem_empty x hx).elim) (l s)
    -- skip levels until the new element occurs
    obtain ⟨m', hm'⟩ := ((mem_conds hTV).mp ht).2.exists_full ((h2 x).mpr hDx)
    obtain ⟨t', ht', h1', h2', h3', h4', h5', -⟩ := exists_fill (e₀ := ∅) hT ht h3 hD
      (fun x ↦ (h2 x).mp) (by simp) (ZFSet.empty_subset _)
        (fun x hx ↦ (ZFSet.notMem_empty x hx).elim) (m' + 1)
    rw [hU0] at h3 h3'
    refine ⟨t', ht', h1'.trans h1, h2', by rwa [hU0] at h3', fun n hn ↦ h4' n 0 0 (h4 n (m s) 0 hn
      fun j _ ↦ hsk' j) fun _ _ ↦ Nat.zero_le _, h4' _ 1 1 (h4 _ (l s) 1 (hl s) fun j hj ↦ hsk hj)
        fun j hj ↦ (Nat.le_add_left 1 m').trans (hsk hj), fun E' b h ↦ ?_⟩
    obtain ⟨E₁, a₁, h5, -, h6⟩ := h5' 1 E' b h
    exact h6 (hm' _ ((Nat.le_succ m').trans (hsk le_rfl)) E₁ a₁ h5)
  choose t ht htu htD htr htn htn' htx using hfill
  have hts s := ((mem_conds hTV).mp (ht s)).2
  have hroot {s E' a'} (h : Nd (t s) 0 E' a') : E' = E s ∧ a' = a s := by
    obtain ⟨E₁, a₁, -, h1⟩ := (hts s).root
    exact ⟨(h1 _ _ h).1.trans (h1 _ _ (htr s)).1.symm, (h1 _ _ h).2.trans (h1 _ _ (htr s)).2.symm⟩
  obtain ⟨C, hCV, -, hCe⟩ := exists_isFiniteIn_of_finite (M := V) (Set.finite_range t) (by
    rintro _ ⟨s, rfl⟩
    exact ((mem_conds hTV).mp (ht s)).1)
  have hCe' : {q | q ∈ C} = Set.range t := Set.ext hCe
  have hmC s : t s ∈ C := (hCe _).mpr ⟨s, rfl⟩
  have hgr : Grafts T R p i C (· ∈ D) := by
    refine ⟨hps, fun q hq ↦ ?_, hCe' ▸ Set.finite_range t, fun q hq x ↦ ?_, hDp,
      fun q hq E' a' h ↦ ?_, fun q hq q' hq' E₁ a₁ E₂ a₂ h1 h2 hc ↦ ?_, fun E' a' h ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      exact hts s
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      exact htD s x
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      obtain ⟨rfl, rfl⟩ := hroot h
      exact hps.pred (hE s)
    · obtain ⟨s, rfl⟩ := (hCe q).mp hq
      obtain ⟨s', rfl⟩ := (hCe q').mp hq'
      obtain ⟨rfl, rfl⟩ := hroot h1
      obtain ⟨rfl, rfl⟩ := hroot h2
      obtain ⟨h3, h4⟩ := hps.sep (hE s) (hE s') hc
      rw [show s = s' from Subtype.ext (by rw [he s, he s', h3, h4])]
    · obtain ⟨E₁, a₁, h1, h2⟩ := hps.exists_above (Nat.le_succ i) h
      obtain ⟨s, rfl, rfl⟩ := hnd h1
      exact ⟨t s, hmC s, _, _, htr s, h2⟩
  obtain ⟨p', hp'V, hp'⟩ := exists_graft hTV hpV hCV hgr
  have hp's := hp'.isSys hgr
  -- the good nodes, and the settled systems
  obtain ⟨L, hLK, hLe⟩ := finite_mem_submodel hK (s := {z | ∃ s : ι, z = ZFSet.pair (E s) (a s) ∧
    Good V T R K W i (3 ^ i) p (E s) (a s)}) ((Set.finite_range fun s ↦
      ZFSet.pair (E s) (a s)).subset fun z ⟨s, hz, _⟩ ↦ ⟨s, hz.symm⟩) ⟨p, hp⟩ fun z ⟨s, hz, _⟩ ↦ by
        obtain ⟨h1, h2⟩ := (hE s).mem_submodel hK hTV hp hps
        exact hz ▸ hK.pair h1 h2
  have hLf : L ∈ fin V (ZFSet.prod (fin V T) (fin V T)) := by
    have hF := fin_mem hTV
    refine (mem_fin (prod_mem hF hF)).mpr ⟨fun z hz ↦ ?_, ((Set.finite_range fun s ↦
      ZFSet.pair (E s) (a s))).subset fun z hz ↦ ?_⟩
    · obtain ⟨s, rfl, -⟩ := (hLe z).mp hz
      exact (ZFSet.pair_mem_prod.mp (hps.subset_amb hTV (hE s))).2
    · obtain ⟨s, rfl, -⟩ := (hLe z).mp hz
      exact ⟨s, rfl⟩
  have hLg {E' a'} (h : Nd p (i + 1) E' a') :
      ZFSet.pair E' a' ∈ L ↔ Good V T R K W i (3 ^ i) p E' a' := by
    refine (hLe _).trans ⟨?_, fun h' ↦ ?_⟩
    · rintro ⟨s, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact h2
    · obtain ⟨s, rfl, rfl⟩ := hnd h
      exact ⟨s, rfl, h'⟩
  have hUf : (⋃ s, {g | g ∈ U s}).Finite := Set.finite_iUnion fun s ↦ ((mem_fin hC).mp (hU s)).2
  have hUW' : ∀ g ∈ ⋃ s, {g | g ∈ U s}, ZFSet.pair (zfNat i) g ∈ W := fun g hg ↦ by
    obtain ⟨s, hg⟩ := Set.mem_iUnion.mp hg
    exact hUW s g hg
  obtain ⟨H, hHK, hHe⟩ := finite_mem_submodel hK hUf ⟨p, hp⟩ fun g hg ↦ (hW i g (hUW' g hg)).1
  have hHW g (hg : g ∈ H) := hUW' g ((hHe g).mp hg)
  have hHf : H ∈ fin V (conds V T R) := (mem_fin hC).mpr ⟨fun g hg ↦ (hW i g (hHW g hg)).2,
    hUf.subset fun g hg ↦ (hHe g).mp hg⟩
  refine ⟨L, hLf, H, hHf, hHW, fun E' a' h ↦ hLg h, hG.step p hp hpC i x hx hxT L hLK hLf H hHK
    hHf ⟨p', (mem_conds hTV).mpr ⟨hp'V, hp's⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · refine hp'.below hgr (fun q hq ↦ ?_) fun j _ E' a' h ↦ ⟨j, E', a', h, .self⟩
    obtain ⟨s, rfl⟩ := (hCe q).mp hq
    exact (htu s).trans (hup s)
  · intro j hj E' _ a' _
    rcases Nat.le_succ_iff.mp hj with hj | rfl
    · exact hp'.low hj
    · refine (hp'.high (i := 0)).trans ⟨fun ⟨q, hq, h⟩ ↦ ?_, fun h ↦ ?_⟩
      · obtain ⟨s, rfl⟩ := (hCe q).mp hq
        obtain ⟨rfl, rfl⟩ := hroot h
        exact hE s
      · obtain ⟨s, rfl, rfl⟩ := hnd h
        exact ⟨t s, hmC s, htr s⟩
  · intro E' _ a' _ h
    obtain ⟨q, hq, h⟩ := (hp'.high (i := 1)).mp h
    obtain ⟨s, rfl⟩ := (hCe q).mp hq
    exact htx s E' a' h
  · refine hp'.normFrom (i := 1) fun q hq ↦ ?_
    obtain ⟨s, rfl⟩ := (hCe q).mp hq
    exact htn' s
  · intro E' _ a' _ h hL
    obtain ⟨s, rfl, rfl⟩ := hnd h
    obtain ⟨h1, h2⟩ := hug s ((hLg h).mp hL)
    refine ⟨hp'.norm_high (i := 0) (hmC s) (htn s _ h1 0 le_rfl _ _ (htr s)),
      fun r hr hrp k E₁ _ a₁ _ hrn ha ↦ ?_⟩
    obtain ⟨r', hr', h3, h4⟩ := exists_below_graft hT hgr hp' hr hrp (hmC s) (htr s) hrn ha
    obtain ⟨g, hg, h5⟩ := h2 r' hr' (h4.trans (htu s))
    exact .mono ⟨g, (hHe g).mpr (Set.mem_iUnion.mpr ⟨s, hg⟩), h5⟩ h3
  · intro E' _ a' _ h hL
    obtain ⟨s, rfl, rfl⟩ := hnd h
    exact hp'.norm_high (i := 0) (hmC s) (htn s _
      (hub s fun h' ↦ hL ((hLg h).mpr h')) 0 le_rfl _ _ (htr s))

end TopologyByExample.Forcing.CompactLSpaces
