/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FilterLaver.CoidealReal
public import TopologyByExample.Forcing.FilterLaver.CoidealStem
public import TopologyByExample.Forcing.Model.Sections

/-!
# Laver forcing with selective coideals has stems

We iterate a definable step along the nodes of a condition: if each state has good successors at the
immediate successors of its stem in some extension with the same stem, then a condition can be found
such that each generic set containing it yields an infinite sequence of states. Together with the
properties which concern one step, this shows that the copies of the forcing are forcings
with stems in the sense of `Stemmed`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias CreatureTower RandomKept RandomKept.Stem
open PartitionForcing.Different (Copy)

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {C D F G L X Y Z e f s t u v z k l x y : ZFSet.{u}} {ℙ : ForcingPoset N}

/-- A timed state. -/
private abbrev timed (n v C z : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair n (lstate v C z)

private theorem timed_inj {n v C z n' v' C' z' : ZFSet.{u}}
    (h : timed n v C z = timed n' v' C' z') : n = n' ∧ v = v' ∧ C = C' ∧ z = z' := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, lstate_inj h2⟩

/-- The timed state `y` is a step from the timed state `x`, to the successor of `t` by `k`. -/
private def Good (P l Z L : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (t x k y : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ C ∈ P, ∃ z ∈ Z, ∃ C' ∈ P, ∃ z' ∈ Z, x = timed n t C z ∧
    y = timed (insert n n) (snoc t k) C' z' ∧ lstate (snoc t k) C' z' ∈ L ∧
      ZFSet.pair C' C ∈ l ∧ R n (lstate t C z) (lstate (snoc t k) C' z')

private theorem definable_good {P l Z L : ZFSet.{u}}
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hP : P ∈ N) (hl : l ∈ N) (hZ : Z ∈ N)
    (hL : L ∈ N) (hR : Definable3 N R) :
    DefinablePred N fun ρ ↦ Good P l Z L R (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hω := omega_mem (M := N)
  unfold Good
  zfdef [hR, DefTerm.snoc (V := N) (.var 5) (.var 7)]

section

variable {hC : Family N C} (he : Copy (poset hC) ℙ e)

include he

/-- **The condition of the construction.** A function `f` on the finite sequences describes the
states, and `G` consists of the terms with good successors. -/
private theorem exists_body {Z L : ZFSet.{u}} (hL : Labels ℙ (StemOf e) L Z)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 N R)
    (hstep : ∀ k ∈ ZFSet.omega, ∀ v C z, lstate v C z ∈ L → ∃ W, ℙ.Le W C ∧ StemOf e W v ∧
      ∀ j ∈ ZFSet.omega, (∃ Y, ℙ.Le Y W ∧ StemOf e Y (snoc v j)) → ∃ C' z',
        lstate (snoc v j) C' z' ∈ L ∧ ℙ.Le C' C ∧ R k (lstate v C z) (lstate (snoc v j) C' z'))
    {C₀ z₀ : ZFSet.{u}} (h₀ : lstate s C₀ z₀ ∈ L) :
    ∃ f G, Body N C G ∧ apply f s = timed (zfNat 0) s C₀ z₀ ∧
      (∀ t ∈ finSeqs ZFSet.omega, ∀ n v C z F, apply f t = timed n v C z → Lifts e v F C →
        s ⊆ t → ∀ u ∈ finSeqs ZFSet.omega, t ⊆ u → sectionOf G u ⊆ sectionOf F u) ∧
      ∀ t ∈ finSeqs ZFSet.omega, s ⊆ t → ∀ k ∈ sectionOf G t, ∀ n C z, apply f t = timed n t C z →
        Good ℙ.P ℙ.le Z L R t (apply f t) k (apply f (snoc t k)) := by
  have hω := omega_mem (M := N)
  have hFS := finSeqs_mem_of_mem (M := N) hω
  have hP := ℙ.P_mem
  have hle := ℙ.le_mem
  have hZ := hL.data
  have hLN := hL.mem
  have heN := he.mem
  have hBN : bodies N C ∈ N := bodies_mem hC.mem
  have hdg := definable_good hP hle hZ hLN hR
  have hmem {v C z : ZFSet.{u}} (hx : lstate v C z ∈ L) :
      v ∈ finSeqs ZFSet.omega ∧ C ∈ ℙ.P ∧ z ∈ Z := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hL.sub hx)
    exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩
  have hs := (hmem h₀).1
  let S := ZFSet.prod ZFSet.omega L
  have hS : S ∈ N := prod_mem hω hLN
  have hSi {x : ZFSet.{u}} (hx : x ∈ S) : ∃ n ∈ ZFSet.omega, ∃ v C z F, x = timed n v C z ∧
      lstate v C z ∈ L ∧ Lifts e v F C := by
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨v, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hL.sub hy)
    obtain ⟨C', -, z, -, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨F, hF⟩ := hL.stem hy
    exact ⟨n, hn, v, C', z, F, rfl, hy, hF⟩
  have hgS {t x k y : ZFSet.{u}} (h : Good ℙ.P ℙ.le Z L R t x k y) : y ∈ S := by
    obtain ⟨n, hn, -, -, -, -, C', -, z', -, -, rfl, h1, -⟩ := h
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_succ hn, h1⟩
  let Gd (t x k : ZFSet.{u}) : Prop := ∃ y ∈ S, Good ℙ.P ℙ.le Z L R t x k y
  have hGd : Definable3 N Gd := .bex' (.const hS) (app4 hdg (.var 1) (.var 2) (.var 3) (.var 0))
  obtain ⟨f, hf, hff, hf0, hfE⟩ := exists_recursion hs hS
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, h₀⟩)
    (E := fun t x k y ↦ Good ℙ.P ℙ.le Z L R t x k y ∨
      (¬ Gd t x k ∧ y = x)) (.or hdg (by clear_value Gd; zfdef [hGd])) fun t ht hst x hx k hk ↦ by
      by_cases h : ∃ y ∈ S, Good ℙ.P ℙ.le Z L R t x k y
      · obtain ⟨y, hy, h⟩ := h
        exact ⟨y, hy, .inl h⟩
      · exact ⟨x, hx, .inr ⟨h, rfl⟩⟩
  have hfi := isFunction_of_isFunc hff
  have hfS {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) := apply_mem_codomain hff ht
  have hfp {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) : ZFSet.pair t (apply f t) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ ht)
  let G := ZFSet.pairSep (fun u k ↦ ∃ x ∈ S, ZFSet.pair u x ∈ f ∧ ∃ n ∈ ZFSet.omega,
    ∃ v ∈ finSeqs ZFSet.omega, ∃ C' ∈ ℙ.P, ∃ z ∈ Z, x = timed n v C' z ∧ ∃ F ∈ bodies N C,
      ZFSet.pair (ZFSet.pair v F) C' ∈ e ∧ k ∈ sectionOf F u ∧
        (v = u → Gd u x k)) (finSeqs ZFSet.omega) ZFSet.omega
  have hG : G ∈ N := pairSep_mem (by
    clear_value Gd
    zfdef [hGd, DefTerm.sectionOf (N := N) (.var 0) (.var 6)]) hFS hω
  have hGi {t n v C' z F k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega)
      (hx : apply f t = timed n v C' z) (hF : Lifts e v F C') : k ∈ sectionOf G t ↔
        k ∈ sectionOf F t ∧ (v = t → ∃ y ∈ S, Good ℙ.P ℙ.le Z L R t (apply f t) k y) := by
    obtain ⟨hv, hFb, hCP⟩ := hF.parts he
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun h ↦
      ⟨t, ht, k, hFb.omega h.1, rfl, _,
      hfS ht, hfp ht, ?_⟩⟩)
    · rintro ⟨_, -, _, -, h1, x, -, h2, n', -, v', -, C'', -, z', -, rfl, F', -, h3, h4, h5⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      have h6 := apply_eq_of_mem hfi h2
      obtain ⟨-, rfl, rfl, -⟩ := timed_inj (hx.symm.trans h6)
      obtain ⟨-, rfl⟩ := hF.unique he h3
      exact ⟨h4, h6 ▸ h5⟩
    · obtain ⟨n', hn', v', C'', z', -, h1, h2, -⟩ := hSi (hfS ht)
      obtain ⟨rfl, rfl, rfl, rfl⟩ := timed_inj (hx.symm.trans h1)
      exact ⟨n, hn', v, hv, C', hCP, z, (hmem h2).2.2, hx, F, mem_bodies.mpr hFb, hF, h⟩
  refine ⟨f, G, ⟨hG, fun z hz ↦ ?_, fun u hu ↦ ?_⟩, hf0, fun t ht n v C' z F hx hF hst u
    hu htu ↦ ?_, fun t ht hst k hk n C' z hx ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨n, hn, v, C', z, F, hx, hxL, hF⟩ := hSi (hfS hu)
    obtain ⟨hv, hFb, hCP⟩ := hF.parts he
    by_cases hvu : v = u
    · subst hvu
      obtain ⟨W, hW, ⟨F', hWF⟩, h1⟩ := hstep n hn v C' z hxL
      obtain ⟨-, hFb', hWP⟩ := hWF.parts he
      refine (hC.coideal v hu).up _ (hFb'.part v hu) _ (sectionOf_mem hG (seq_mem hu)) (fun k hk ↦
        ?_)
        fun k hk ↦ ?_
      · have hkω := hFb'.omega hk
        obtain ⟨Y, hY⟩ := hFb'.exists_lifts he (snoc_mem_finSeqs hu hkω)
        obtain ⟨C'', z', h2, h3, h4⟩ := h1 k hkω ⟨Y, (lifts_le he hY hWF).mpr
          ⟨reach_of_mem hu hkω hk, .refl⟩, F', hY⟩
        refine (hGi hu hx hF).mpr ⟨((lifts_le he hWF hF).mp hW).2 v hu (fun _ h ↦ h) hk, fun _ ↦ ?_⟩
        have h5 : Good ℙ.P ℙ.le Z L R v (apply f v) k (timed (insert n n) (snoc v k) C'' z') :=
          ⟨n, hn, C', hCP, z, (hmem hxL).2.2, C'', h3.mem_left, z', (hmem h2).2.2, hx, rfl, h2,
            h3, h4⟩
        exact ⟨_, hgS h5, h5⟩
      · exact hFb.omega ((hGi hu hx hF).mp hk).1
    · have : sectionOf G u = sectionOf F u := ZFSet.ext fun k ↦
        (hGi hu hx hF).trans (and_iff_left fun h ↦ (hvu h).elim)
      exact this ▸ hFb.part u hu
  · have key : ∀ n' v' D z' F', apply f u = timed n' v' D z' → Lifts e v' F' D → Thin u F' F := by
      refine seq_induction ht (P := fun u ↦ ∀ n' v' D z' F', apply f u = timed n' v' D z' →
        Lifts e v' F' D → Thin u F' F) (fun n' v' D z' F' h1 h2 ↦ ?_)
        (fun u hu htu k hk ih n' v' D z' F' h1 h2 ↦ ?_) hu htu
      · obtain ⟨-, rfl, rfl, -⟩ := timed_inj (hx.symm.trans h1)
        obtain ⟨-, rfl⟩ := hF.unique he h2
        exact .refl
      · rcases hfE u hu (fun _ h ↦ htu (hst h)) k hk with h3 | ⟨-, h3⟩
        · obtain ⟨m, -, D₁, -, z₁, -, D₂, -, z₂, -, h4, h5, h6, h7, -⟩ := h3
          obtain ⟨-, rfl, rfl, -⟩ := timed_inj (h1.symm.trans h5)
          have h8 := hfS hu
          rw [h4] at h8
          obtain ⟨F₁, hF₁⟩ := hL.stem (ZFSet.pair_mem_prod.mp h8).2
          exact ((lifts_le he h2 hF₁).mp h7).2.trans
            ((ih _ _ _ _ _ h4 hF₁).mono (subset_snoc _ _))
        · exact (ih _ _ _ _ _ (h3.symm.trans h1) h2).mono (subset_snoc _ _)
    obtain ⟨n', -, v', D, z', F', h1, -, h2⟩ := hSi (hfS hu)
    exact fun k hk ↦ key _ _ _ _ _ h1 h2 u hu (fun _ h ↦ h) ((hGi hu h1 h2).mp hk).1
  · have h0 := hfS ht
    rw [hx] at h0
    obtain ⟨F, hF⟩ := hL.stem (ZFSet.pair_mem_prod.mp h0).2
    obtain ⟨h1, h2⟩ := (hGi ht hx hF).mp hk
    obtain ⟨y, hy, h3⟩ := h2 rfl
    exact (hfE t ht hst k ((hF.parts he).2.1.omega h1)).resolve_right fun h ↦ h.1 ⟨y, hy, h3⟩

omit he in
/-- The generic sequence through a condition. -/
private theorem exists_path {H : Set ZFSet.{u}} (hH : IsGeneric (poset hC) H)
    (h : ZFSet.pair s G ∈ H) : ∃ t : ℕ → ZFSet.{u}, t 0 = s ∧
      (∀ n, ZFSet.pair (t n) G ∈ H ∧ s ⊆ t n ∧ ∃ k ∈ sectionOf G (t n), t (n + 1) = snoc (t n) k) ∧
      ∀ p ∈ H, ∀ n, ∃ m ≥ n, ∃ X, ZFSet.pair (t m) X ∈ H ∧ (poset hC).Le (ZFSet.pair (t m) X) p ∧
        Thin (t m) X G := by
  obtain ⟨hs, hG⟩ := parts_of_mem hH h
  have hnext {t : ZFSet.{u}} (ht : ZFSet.pair t G ∈ H) :
      ∃ k ∈ sectionOf G t, ZFSet.pair (snoc t k) G ∈ H := by
    obtain ⟨htF, -⟩ := parts_of_mem hH ht
    obtain ⟨u, X, hu, hdu, h1, h2⟩ := exists_long_mem hH ht (finSeqs_dom_mem_omega htF)
    obtain ⟨huF, hX⟩ := parts_of_mem hH hu
    rcases h1.eq_or_first htF huF with rfl | ⟨k, hk, hkG, hku⟩
    · exact (ZFSet.mem_irrefl _ hdu).elim
    · have hsk := snoc_mem_finSeqs htF hk
      exact ⟨k, hkG, hH.upward hu (hG.mem_P hC hsk) (hG.le hC hsk hX huF
        (h1.of_le (subset_snoc _ _) hku) (h2.mono fun _ h ↦ h))⟩
  choose! g hg hgH using fun t (ht : ZFSet.pair t G ∈ H) ↦ hnext ht
  obtain ⟨t, ht0, htS⟩ : ∃ t : ℕ → ZFSet.{u}, t 0 = s ∧ ∀ n, t (n + 1) = snoc (t n) (g (t n)) :=
    ⟨fun n ↦ n.rec s fun _ t ↦ snoc t (g t), rfl, fun _ ↦ rfl⟩
  have ht (n : ℕ) : ZFSet.pair (t n) G ∈ H ∧ s ⊆ t n := by
    induction n with
    | zero => exact ⟨by rwa [ht0], ht0 ▸ fun _ h ↦ h⟩
    | succ n ih =>
      rw [htS]
      exact ⟨hgH _ ih.1, fun _ h ↦ subset_snoc _ _ (ih.2 h)⟩
  have htF (n : ℕ) := (parts_of_mem hH (ht n).1).1
  refine ⟨t, ht0, fun n ↦ ⟨(ht n).1, (ht n).2, _, hg _ (ht n).1, htS n⟩, fun p hp n ↦ ?_⟩
  obtain ⟨c, hc, h1, h2⟩ := hH.directed hp (ht n).1
  obtain ⟨u, hu, X, hX, rfl, h3, h4⟩ := of_le hC h2
  by_contra hno
  have hne (m : ℕ) (hm : m ≥ n) : t m ≠ u := fun h5 ↦
    hno ⟨m, hm, X, h5 ▸ hc, h5 ▸ h1, h5 ▸ h4⟩
  -- the sequence stays below `u`
  have hsub (m : ℕ) (hm : m ≥ n) : Reach (t m) G u := by
    induction m, hm using Nat.le_induction with
    | base => exact h3
    | succ m hm ih =>
      obtain ⟨k, hk, -, hku⟩ := (ih.eq_or_first (htF m) hu).resolve_left (hne m hm)
      have hgk : g (t m) = k := by
        obtain ⟨c', -, h5, h6⟩ := hH.directed hc (ht (m + 1)).1
        obtain ⟨w, hw, W, -, rfl, h7, -⟩ := of_le hC h5
        obtain ⟨w', -, W', -, h8, h9, -⟩ := of_le hC h6
        obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h8
        exact snoc_index_eq_of_subset hw (htS m ▸ h9.1) fun _ h ↦ h7.1 (hku h)
      exact ih.of_le (htS m ▸ subset_snoc _ _) (by rwa [htS, hgk])
  obtain ⟨a, ha⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (htF 0))
  have hdom (m : ℕ) : dom (t m) = zfNat (a + m) := by
    induction m with
    | zero => exact ha
    | succ m ih =>
      rw [htS, dom_snoc (htF m) (hG.omega (hg _ (ht m).1)), ih]
      rfl
  obtain ⟨b, hb⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hu)
  have h5 : dom (t (n + b + 1)) ⊆ dom u := fun x hx ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨y, (hsub (n + b + 1) (by omega)).1 hy⟩
  rw [hdom, hb] at h5
  have := zfNat_subset_iff.mp h5
  omega

/-- **Fusion along definable steps.** -/
theorem exists_run_copy {Z L : ZFSet.{u}} (hL : Labels ℙ (StemOf e) L Z)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 N R)
    (hstep : ∀ k ∈ ZFSet.omega, ∀ v C z, lstate v C z ∈ L → ∃ W, ℙ.Le W C ∧ StemOf e W v ∧
      ∀ j ∈ ZFSet.omega, (∃ Y, ℙ.Le Y W ∧ StemOf e Y (snoc v j)) → ∃ C' z',
        lstate (snoc v j) C' z' ∈ L ∧ ℙ.Le C' C ∧ R k (lstate v C z) (lstate (snoc v j) C' z'))
    {C₀ z₀ : ZFSet.{u}} (h₀ : lstate s C₀ z₀ ∈ L) :
    ∃ q, ℙ.Le q C₀ ∧ StemOf e q s ∧ ∀ G, IsGeneric ℙ G → q ∈ G →
      ∃ x : ℕ → ZFSet.{u}, x 0 = lstate s C₀ z₀ ∧ ∀ k, x k ∈ L ∧
        (∃ v C z, x k = lstate v C z ∧ C ∈ G) ∧ R (zfNat k) (x k) (x (k + 1)) ∧
          ∀ p ∈ G, ∃ n ≥ k, ∃ v C z, x n = lstate v C z ∧ ∃ p' ∈ G, StemOf e p' v ∧
            ℙ.Le p' p ∧ ℙ.Le p' C := by
  obtain ⟨f, G, hG, hf0, hthin, hgood⟩ := exists_body he hL hR hstep h₀
  obtain ⟨F₀, hF₀⟩ := hL.stem h₀
  have hs := (hF₀.parts he).1
  obtain ⟨q, hq⟩ := hG.exists_lifts he hs
  refine ⟨q, (lifts_le he hq hF₀).mpr ⟨.refl, fun u hu hsu ↦ hthin s hs _ _ _ _ _ hf0 hF₀
    (fun _ h ↦ h) u hu hsu⟩, ⟨G, hq⟩, fun K hK hqK ↦ ?_⟩
  have hH := he.embedding.preimage_isGeneric hK
  have hHi {p x : ZFSet.{u}} (h : ZFSet.pair p x ∈ e) : p ∈ he.embedding.preimage K ↔ x ∈ K := by
    have h1 : apply e p = x := apply_eq_of_mem (isFunction_of_isFunc he.func) h
    exact ⟨fun h2 ↦ h1 ▸ h2.2, fun h2 ↦ ⟨(he.mem_P h).1, show apply e p ∈ K from h1 ▸ h2⟩⟩
  obtain ⟨t, ht0, ht, hcof⟩ := exists_path hH ((hHi hq).mpr hqK)
  have htF (n : ℕ) := (parts_of_mem hH (ht n).1).1
  have key (n : ℕ) : ∃ C z, apply f (t n) = timed (zfNat n) (t n) C z ∧ lstate (t n) C z ∈ L := by
    induction n with
    | zero => exact ⟨C₀, z₀, ht0 ▸ hf0, ht0 ▸ h₀⟩
    | succ n ih =>
      obtain ⟨C', z', h1, h2⟩ := ih
      obtain ⟨-, hst, k, hk, h3⟩ := ht n
      obtain ⟨m, -, C₁, -, z₁, -, C₂, -, z₂, -, h4, h5, h6, -⟩ :=
        hgood _ (htF n) hst k hk _ _ _ h1
      obtain ⟨rfl, -⟩ := timed_inj (h1.symm.trans h4)
      exact ⟨C₂, z₂, h3 ▸ h5, h3 ▸ h6⟩
  choose D z hD hDL using key
  have hstem (n : ℕ) : ∃ X, Lifts e (t n) G X ∧ X ∈ K ∧ ℙ.Le X (D n) := by
    obtain ⟨X, hX⟩ := hG.exists_lifts he (htF n)
    obtain ⟨F, hF⟩ := hL.stem (hDL n)
    exact ⟨X, hX, (hHi hX).mp (ht n).1, (lifts_le he hX hF).mpr ⟨.refl, fun u hu htu ↦
      hthin _ (htF n) _ _ _ _ _ (hD n) hF (ht n).2.1 u hu htu⟩⟩
  refine ⟨fun n ↦ lstate (t n) (D n) (z n), ?_, fun n ↦ ⟨hDL n, ?_, ?_, fun p hp ↦ ?_⟩⟩
  · obtain ⟨-, -, h1, h2⟩ := timed_inj ((ht0 ▸ hD 0).symm.trans hf0)
    simp only [ht0, h1, h2]
  · obtain ⟨X, -, hX, hXD⟩ := hstem n
    exact ⟨_, _, _, rfl, hK.upward hX hXD.mem_right hXD⟩
  · obtain ⟨-, hst, k, hk, h3⟩ := ht n
    obtain ⟨m, -, C₁, -, z₁, -, C₂, -, z₂, -, h4, h5, -, -, h6⟩ :=
      hgood _ (htF n) hst k hk _ _ _ (hD n)
    obtain ⟨rfl, -, rfl, rfl⟩ := timed_inj ((hD n).symm.trans h4)
    obtain ⟨-, -, h7, h8⟩ := timed_inj ((h3 ▸ hD (n + 1)).symm.trans h5)
    simp only [h3, h7, h8]
    exact h6
  · obtain ⟨p₀, hp₀⟩ := he.surj p (hK.subset hp)
    obtain ⟨m, hm, X, hX, hXp, hXG⟩ := hcof p₀ ((hHi hp₀).mpr hp) n
    obtain ⟨Y, hY⟩ := he.image (hH.subset hX)
    obtain ⟨W, hW, -, hWD⟩ := hstem m
    exact ⟨m, hm, _, _, _, rfl, Y, (hHi hY).mp hX, ⟨X, hY⟩, (he.le _ _ _ _ hY hp₀).mp hXp,
      ((lifts_le he hY hW).mpr ⟨.refl, hXG⟩).trans hWD⟩

/-- **The copies of Laver forcing with selective coideals are forcings with stems**, if the coideals
satisfy the condition about sequences of infinite sets. -/
theorem stemmed_copy (hR : HasSequences N C) : Stemmed ℙ (StemOf e) where
  definable := definable_stemOf he
  mem h := (h.choose_spec.parts he).2.2
  seq h := (h.choose_spec.parts he).1
  exists_stem X hX := by
    obtain ⟨t, F, h⟩ := exists_lifts he hX
    exact ⟨t, F, h⟩
  unique h h' := (h.choose_spec.unique he h'.choose_spec).1
  exists_succ h b := exists_succ_copy he h b
  reads h hU ht := exists_readsAt_copy he h hU ht
  front h hD hDd := exists_fronted_copy he h hD hDd
  rich h := exists_isRich he hR h
  run hL _ hR hstep _ _ _ h₀ := exists_run_copy he hL hR hstep h₀

end

end TopologyByExample.Forcing.CoidealTree
