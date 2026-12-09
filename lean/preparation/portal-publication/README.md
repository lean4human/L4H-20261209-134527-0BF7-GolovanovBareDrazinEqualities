# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Characterizing bare Drazin equalities with arbitrary input cores (Golovanov, Problem 10.1)

## Original statement

    Let \(R\) be a unital associative ring and let \(a,c\in R\) be finite-Drazin invertible. Assume \(a+c\) is a unit. Put \(b=(a+c)^{-1}\) and \(t=a-aba\). Characterize the pairs \((a,c)\) for which \(t\) is finite-Drazin invertible and \(t^D=a^D+c^D\). The two input core idempotents may coincide or differ.
    
    For the characterization in the Lean target, put \(u=a^D\), \(v=c^D\), \(p=au\), \(r=cv\), \(z=r-p\), \(n_a=a-pa\), and \(n_c=c-rc\). Prove that the desired property holds exactly when all three conditions hold
    \[
    abz=zba,\qquad zbz=0,\qquad cbn_a bc+abn_c ba\ \text{is nilpotent}.
    \]

## Source or original work

    Yaashaa Golovanov, Spectral Coincidence and Generalized Hua Inversion in Rings and Banach Algebras, arXiv:2611.19664v1 (2026). §10, Problem 10.1 (printed p. 29). The finite Drazin definition follows Lemma 2.2 (printed p. 3).

## Definitions and assumptions

    For \(x\in R\), its finite Drazin inverse \(y=x^D\) is the unique element satisfying \(yxy=y\), \(xy=yx\), and nilpotence of \(x-(xy)x\). The inverse \(b\) is two-sided, so \((a+c)b=b(a+c)=1\).
